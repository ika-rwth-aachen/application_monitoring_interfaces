# Top-level message published by the ShadowModeEvaluatorRule for every evaluated frame pair.
# Combines the frame's metrics, the per-object discrepancies, trigger decisions and
# rolling-window aggregated statistics.

std_msgs/Header header

# Metadata of the two ML models being compared (all fields optional)
ModelInfo baseline_model
ModelInfo candidate_model

# True when a (non-suppressed) recording was triggered in this frame
bool threshold_exceeded

# Human-readable summary of the trigger(s) in this frame (empty if none)
string trigger_reason

# Metrics for the current frame
FrameMetrics frame

# Objects with a discrepancy category other than AGREEMENT
ObjectDiscrepancy[] discrepancies

# Trigger decisions in this frame (empty in most frames; includes suppressed triggers)
TriggerEvent[] triggers

# Rolling-window aggregated metrics and temporal state
AggregatedMetrics window
