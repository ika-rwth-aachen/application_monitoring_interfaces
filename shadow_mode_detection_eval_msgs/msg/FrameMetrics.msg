# Per-frame discrepancy metrics from one evaluated baseline/candidate frame pair.
# Objects are associated class-agnostically by Hungarian assignment on rotated BEV IoU.

# Header stamp of the evaluated object-list pair
builtin_interfaces/Time frame_stamp

# Number of accepted pairs (AGREEMENT + LOCALIZATION + CLASSIFICATION)
int32 matched_count

# Objects without counterpart (incl. MERGE / DUPLICATE_SPLIT objects)
int32 baseline_only_count
int32 candidate_only_count

# Fraction of unmatched objects: (baseline_only + candidate_only) / total
float64 divergence_ratio

# Mean absolute deltas of accepted pairs
float64 mean_delta_position    # [m] 3D center distance
float64 mean_delta_yaw         # [rad] wrap-around aware
float64 mean_delta_confidence  # existence probability

# Number of accepted pairs whose dominant class label differs
int32 class_mismatches

# Object counts per DiscrepancyCategory (indexed by DiscrepancyCategory value)
int32[] category_counts

# Discrepancy score D_t: fraction of objects (accepted pairs counted once) with category != AGREEMENT
float64 discrepancy_score

# Contribution of each DiscrepancyCategory to D_t (indexed by DiscrepancyCategory value)
float64[] score_components

# Common-mode check: mean signed residuals (candidate - baseline) over accepted pairs.
# A clear non-zero mean with low spread indicates a scene-wide offset.
float64 mean_dx            # [m] in the object-list frame
float64 mean_dy            # [m] in the object-list frame
float64 mean_offset        # [m] |(mean_dx, mean_dy)|
float64 mean_d_lon         # [m] along the baseline object heading
float64 mean_d_lat         # [m] across the baseline object heading
float64 mean_dz            # [m]
float64 mean_dl_rel
float64 mean_dw_rel
float64 mean_dh_rel
float64 mean_dyaw          # [rad]
float64 mean_d_confidence
