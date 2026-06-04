# Rolling-window aggregation of FrameMetrics over the last N evaluation cycles.
# Provides statistical summaries to detect systematic model biases over time.

# Number of frames included in this aggregation window
int32 window_size

# 3D position delta statistics [m]
float64 mean_delta_position
float64 std_delta_position
float64 p50_delta_position
float64 p90_delta_position

# Yaw delta statistics [rad]
float64 mean_delta_yaw
float64 std_delta_yaw
float64 p50_delta_yaw
float64 p90_delta_yaw

# Divergence ratio statistics (fraction of unmatched objects per frame)
float64 mean_divergence_ratio
float64 max_divergence_ratio

# Class mismatch rate: class mismatches per matched object, averaged over window
float64 class_mismatch_rate

# Mean ratio of candidate detections to baseline detections (N_candidate / N_baseline)
# Values > 1.0 indicate the candidate detects more objects on average
float64 mean_detection_count_ratio
