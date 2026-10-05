# Rolling-window aggregation of FrameMetrics over the last N evaluated frames plus the
# state of the temporal confirmation logic (CUSUM) and trigger statistics.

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

# Discrepancy score D_t statistics over the window (frame-averaged: every frame weighs equally,
# empty frames count as 0, so these depend on the traffic density)
float64 mean_discrepancy_score
float64 max_discrepancy_score

# Object-pooled discrepancy rate 1 - n_AGREEMENT / N: share of all objects (matched pairs counted once)
# whose category is not AGREEMENT. Independent of how objects are distributed over frames and symmetric
# in baseline / candidate; total_discrepancy_rate is the single scalar for the compared model pair.
float64 window_discrepancy_rate   # pooled over the frames of this window
float64 total_discrepancy_rate    # pooled over all frames since start of the rule
int64[] total_category_counts     # object counts per DiscrepancyCategory since start of the rule

# CUSUM state per monitored channel (all arrays indexed like cusum_channels)
string[] cusum_channels
float64[] cusum_upper           # upper one-sided statistic S+
float64[] cusum_lower           # lower one-sided statistic S- (two-sided channels only, else 0)
float64[] reference_mu
float64[] reference_sigma
bool reference_ready            # false during warm-up (no SYSTEMATIC triggers)

# Counters since start of the rule
int32 frames_evaluated
int32 unpaired_frames           # frames of one model without counterpart of the other
int32 triggers_fired
int32 triggers_suppressed
float64 budget_remaining_s
