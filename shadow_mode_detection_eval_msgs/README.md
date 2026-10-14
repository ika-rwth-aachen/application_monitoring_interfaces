# shadow_mode_detection_eval_msgs

ROS 2 message definitions for the **live shadow-mode evaluation** of 3D object detection models: a *candidate* model runs in parallel to the productive *baseline* model on the same sensor data, and the discrepancy between their object lists is quantified frame by frame, confirmed over time and used to trigger raw-data recordings.

- [Background](#background)
- [Message Overview](#message-overview)
- [Semantics](#semantics)
  - [Discrepancy Categories](#discrepancy-categories)
  - [Discrepancy Metrics](#discrepancy-metrics)
  - [Residual Conventions](#residual-conventions)
  - [Trigger Events](#trigger-events)
  - [Temporal State and Counters](#temporal-state-and-counters)

## Background

Without ground truth, neither model can be declared correct. The messages therefore describe *where and how the two models disagree*, using the baseline as reference, not as truth. Hence the categories are named `BASELINE_ONLY` / `CANDIDATE_ONLY` and not false negative / false positive.

The messages are published by the `ShadowModeEvaluatorRule` of the [`event_detector_recording_trigger_plugin`](https://gitlab.ika.rwth-aachen.de/fb-fi/its-modules/analysis/event_detector_recording_trigger) for **every evaluated baseline/candidate frame pair** (identical header stamps), independent of whether a recording is triggered. The rule processes each frame pair in three stages, which the messages mirror:

| Stage | What happens | Reflected in |
| --- | --- | --- |
| Quantify | Class-agnostic Hungarian association on rotated bird's-eye-view (BEV) IoU, one discrepancy category per object, signed residuals of matched pairs | [`FrameMetrics`](msg/FrameMetrics.msg), [`ObjectDiscrepancy`](msg/ObjectDiscrepancy.msg) |
| Confirm | M-of-N persistence of structural discrepancies; CUSUM on frame-level channels | `ObjectDiscrepancy.persistence_hits` / `confirmed`, [`AggregatedMetrics`](msg/AggregatedMetrics.msg) |
| Decide | Trigger classes `ACUTE` / `SYSTEMATIC` / `POINT`, limited by cooldown and recording budget | [`TriggerEvent`](msg/TriggerEvent.msg) |

In a typical deployment, the [`event_detector_db_recording_plugin`](https://gitlab.ika.rwth-aachen.de/fb-fi/its-modules/analysis/event_detector_db_recording) stores every message in MongoDB, while raw sensor data is only recorded on trigger.

## Message Overview

```
DetectionEvalMetrics                   published once per evaluated frame pair
├── std_msgs/Header header             stamp and frame_id of the evaluated object lists
├── ModelInfo baseline_model
├── ModelInfo candidate_model
├── FrameMetrics frame                 metrics of this frame
├── ObjectDiscrepancy[] discrepancies  all objects with a category other than AGREEMENT
│   └── DiscrepancyCategory category
├── TriggerEvent[] triggers            trigger decisions of this frame (usually empty)
│   ├── DiscrepancyCategory dominant_category
│   └── ObjectDiscrepancy[] objects
└── AggregatedMetrics window           rolling-window statistics, temporal state, counters since start
```

| Message | Description |
| --- | --- |
| [`DetectionEvalMetrics`](msg/DetectionEvalMetrics.msg) | Top-level message; the only one published on a topic |
| [`ModelInfo`](msg/ModelInfo.msg) | Optional metadata of one model: name, version, checkpoint, free-form description |
| [`FrameMetrics`](msg/FrameMetrics.msg) | Per-frame counts per category, discrepancy score `D_t` and its components, mean deltas and common-mode residuals of matched pairs |
| [`ObjectDiscrepancy`](msg/ObjectDiscrepancy.msg) | One non-agreeing object: category, list indices, classes, position, IoU, signed residuals, persistence state |
| [`DiscrepancyCategory`](msg/DiscrepancyCategory.msg) | Enum holder for the discrepancy categories |
| [`TriggerEvent`](msg/TriggerEvent.msg) | One trigger decision: class, morphology, cause, CUSUM statistic, recording ID or suppression reason, remaining budget |
| [`AggregatedMetrics`](msg/AggregatedMetrics.msg) | Statistics over the last `aggregation_window_size` frames, CUSUM state, counters and the run-level discrepancy rate since the rule started |

## Semantics

### Discrepancy Categories

Each object of the union of both lists gets exactly one category. Matched pairs count as **one** object. `iou_fg` and `iou_bg` are rule parameters (TIDE foreground / background thresholds, defaults 0.5 / 0.1).

| Value | Category | Condition |
| --- | --- | --- |
| 0 | `AGREEMENT` | matched, BEV IoU ≥ `iou_fg`, same class |
| 1 | `LOCALIZATION` | matched, `iou_bg` ≤ IoU < `iou_fg`, same class |
| 2 | `CLASSIFICATION` | matched (IoU ≥ `iou_bg`), different class |
| 3 | `DUPLICATE_SPLIT` | unmatched candidate object overlapping an already matched baseline object |
| 4 | `MERGE` | unmatched baseline object overlapping an already matched candidate object |
| 5 | `BASELINE_ONLY` | baseline object without counterpart (potential miss of the candidate) |
| 6 | `CANDIDATE_ONLY` | candidate object without counterpart (potential ghost of the candidate) |

All arrays indexed by category (`category_counts`, `score_components`, `total_category_counts`) have `NUM_CATEGORIES = 7` entries in this order.

### Discrepancy Metrics

| Field | Scope | Definition |
| --- | --- | --- |
| `FrameMetrics.discrepancy_score` (`D_t`) | one frame | `1 - n_AGREEMENT / N` of this frame (0 for an empty frame) |
| `FrameMetrics.score_components[k]` | one frame | `n_k / N` for k ≠ `AGREEMENT`, 0 for `AGREEMENT`; sums up to `D_t` |
| `AggregatedMetrics.window_discrepancy_rate` | rolling window | `1 - n_AGREEMENT / N` pooled over the window |
| `AggregatedMetrics.total_discrepancy_rate` | since rule start | `1 - n_AGREEMENT / N` pooled over all frames: **the single scalar for the compared model pair** |
| `AggregatedMetrics.mean_discrepancy_score` | rolling window | mean of `D_t` over the window frames |

`N` is the number of objects with each matched pair counted once, i.e. the sum over all categories; per frame `N = N_baseline + N_candidate - n_matched`.

Use the pooled rates to compare models. `mean_discrepancy_score` weighs every frame equally and counts empty frames as 0, so it mainly reflects how traffic is distributed over frames. The pooled rates are symmetric: swapping baseline and candidate only relabels `BASELINE_ONLY` ↔ `CANDIDATE_ONLY` and `MERGE` ↔ `DUPLICATE_SPLIT`.

### Residual Conventions

- **Sign:** all residuals are *candidate − baseline*.
- **Matched pairs only:** residuals are `NaN` for objects without a matched counterpart.
- **Frames:**
  - `dx`, `dy` (and `mean_dx`, `mean_dy`) are given in the frame of the object lists (`header.frame_id`, e.g. a site frame such as `roundabout`).
  - `d_lon` / `d_lat` are along / across the heading of the baseline object, with `d_lat` positive to the left. They are independent of the object-list frame.
- **Size:** `dl_rel`, `dw_rel`, `dh_rel` are relative to the baseline dimensions, e.g. `0.1` = candidate box is 10 % longer.
- **Yaw:** `dyaw` is wrapped to [−π, π].
- **Confidence:** `d_confidence` is the difference of the existence probabilities.
- **Common-mode check:** `FrameMetrics.mean_*` average the signed residuals over the matched pairs of a frame. `mean_offset = |(mean_dx, mean_dy)|` is the magnitude of a scene-wide translation offset, e.g. from a calibration or preprocessing difference.
- **`iou_bev` of unmatched objects:** for `DUPLICATE_SPLIT` / `MERGE` it holds the best overlap with the already matched object; for `BASELINE_ONLY` / `CANDIDATE_ONLY` it is 0.

### Trigger Events

| `trigger_class` | `morphology` | Fires when |
| --- | --- | --- |
| `ACUTE` | `MORPH_PERSISTENT_LOCAL` | a `BASELINE_ONLY` / `CANDIDATE_ONLY` / `CLASSIFICATION` object is newly confirmed by M-of-N persistence (once per continuous episode); the confirmed objects are listed in `objects` |
| `SYSTEMATIC` | `MORPH_SYSTEMATIC` | CUSUM alarm on `discrepancy_score` or `baseline_only_rate` |
| `SYSTEMATIC` | `MORPH_COMMON_MODE` | CUSUM alarm on `mean_offset` |
| `POINT` | `MORPH_POINT` | `D_t` crosses the optional `point_threshold` (disabled by default) |

- **Suppressed decisions are published too:** `suppressed = true` with `suppression_reason` `"cooldown"` or `"budget"`, and an empty `recording_id`. Suppression rates can therefore be evaluated from the recorded messages.
- **`recording_id`:** has the format `shadow_<trigger_class>_<morphology>_<unix_time_s>`, e.g. `shadow_acute_persistent_local_1791191803`.
- **`budget_remaining_s`:** the fill level of the recording budget (token bucket, refilled continuously) after the decision; `-1` if the budget is disabled.
- **Top-level flags:** `DetectionEvalMetrics.threshold_exceeded` is true if at least one non-suppressed trigger started a recording in this frame. `trigger_reason` is a human-readable summary of those triggers.

### Temporal State and Counters

- **CUSUM arrays:** `cusum_channels`, `cusum_upper`, `cusum_lower`, `reference_mu` and `reference_sigma` share the same indexing. The channel order is `discrepancy_score`, `baseline_only_rate`, `mean_offset`.
- **One-sided channels:** all channels are currently one-sided (upper), so `cusum_lower` is 0.
- **`reference_ready`:** false during the warm-up phase of the CUSUM reference; no `SYSTEMATIC` triggers are raised then.
- **Counters since rule start:** `frames_evaluated`, `unpaired_frames`, `triggers_fired`, `triggers_suppressed`, `total_category_counts` and `total_discrepancy_rate` accumulate since the rule started. They are not limited to the rolling window. As each shadow-mode comparison runs in its own rule instance, they describe the compared model pair.
- **Unpaired frames:** `unpaired_frames` counts frames of one model without counterpart of the other model. No `DetectionEvalMetrics` is published for such frames.
