# shadow_mode_detection_eval_msgs

ROS 2 message definitions for the live shadow-mode evaluation of 3D object detection models.

In shadow-mode evaluation, a **candidate model** runs in parallel with a productive **baseline model** on the same input data. Since no ground truth is available, quality is assessed by measuring the *divergence* between the two models' outputs:

- **Delta metrics** (matched objects): differences in position, yaw, dimensions, confidence, and object class between corresponding detections of both models
- **Divergence metrics** (unmatched objects): objects seen only by the baseline (*potential false negatives — safety-critical*) or only by the candidate (*potential false positives*)

The messages are published by the `ShadowModeEvaluatorRule` in the `event_detector_recording_trigger_plugin` and carry both **per-frame metrics** and **rolling-window aggregations** (mean, std, percentiles) for systematic bias detection over time.

### Messages

| Type | Description |
| --- | --- |
| [`DetectionEvalMetrics`](msg/DetectionEvalMetrics.msg) | Per-frame and aggregated divergence metrics comparing baseline and candidate 3D object detection |
