# shadow_mode_detection_eval_msgs

ROS 2 message definitions for the live shadow-mode evaluation of 3D object detection models on LiDAR point clouds.

In shadow-mode evaluation, a **candidate model** runs in parallel with a productive **baseline model** on the same input data. Since no ground truth is available, quality is assessed by measuring the *divergence* between the two models' outputs:

- **Delta metrics** (matched objects): differences in position, yaw, dimensions, confidence, and object class between corresponding detections of both models
- **Divergence metrics** (unmatched objects): objects seen only by the baseline (*potential false negatives — safety-critical*) or only by the candidate (*potential false positives*)

The messages are published by the `ShadowModeEvaluatorRule` in the `event_detector_recording_trigger_plugin` on every evaluation cycle, regardless of whether a recording trigger was fired.

### Messages

| Type | Description |
| --- | --- |
| [`DetectionEvalMetrics`](msg/DetectionEvalMetrics.msg) | Top-level message published each evaluation cycle; combines model metadata, a threshold flag, per-frame metrics, and rolling-window aggregations |
| [`ModelInfo`](msg/ModelInfo.msg) | Optional metadata for one ML model: name, version, checkpoint identifier, and a free-form description field |
| [`FrameMetrics`](msg/FrameMetrics.msg) | Per-frame divergence metrics: matched/unmatched object counts, mean Δposition, Δyaw, Δconfidence, and class mismatches |
| [`AggregatedMetrics`](msg/AggregatedMetrics.msg) | Rolling-window statistics over the last N frames: mean, std, P50/P90 for position and yaw deltas, divergence ratio, class mismatch rate, and detection count ratio |
