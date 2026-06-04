# Per-frame divergence metrics from one evaluation cycle of the ShadowModeEvaluatorRule.
# Objects from the baseline and candidate model are matched by minimum 2D center distance.

# Number of matched object pairs (baseline <-> candidate)
int32 matched_count

# Objects detected only by the baseline model (potential false negatives — safety-critical)
int32 baseline_only_count

# Objects detected only by the candidate model (potential false positives)
int32 candidate_only_count

# Fraction of unmatched objects: (baseline_only + candidate_only) / total
float64 divergence_ratio

# Mean 3D center distance of matched pairs [m]
float64 mean_delta_position

# Mean yaw difference of matched pairs, wrap-around aware [rad]
float64 mean_delta_yaw

# Mean existence probability difference of matched pairs [0, 1]
float64 mean_delta_confidence

# Number of matched pairs whose dominant class label differs
int32 class_mismatches
