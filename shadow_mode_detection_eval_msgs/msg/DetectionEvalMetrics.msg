# Top-level message published by the ShadowModeEvaluatorRule on every evaluation cycle.
# Combines the current frame's metrics with rolling-window aggregated statistics.

std_msgs/Header header

# True when at least one trigger threshold was exceeded in this frame (no hysteresis applied).
# The recording trigger uses an additional hysteresis on top of this flag.
bool threshold_exceeded

# Human-readable description of which threshold(s) were exceeded (empty if none)
string trigger_reason

# Metrics for the current evaluation frame
FrameMetrics frame

# Rolling-window aggregated metrics
AggregatedMetrics window
