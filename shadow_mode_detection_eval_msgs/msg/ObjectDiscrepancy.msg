# Per-object discrepancy between baseline and candidate model in one frame.
# Only objects with a category other than AGREEMENT are published.

DiscrepancyCategory category

# Indices into the baseline / candidate ObjectList of the evaluated frame (-1 if none)
int32 baseline_index
int32 candidate_index

# Dominant class (perception_msgs/ObjectClassification type) of either object (0 if none)
uint8 baseline_class
uint8 candidate_class

# Object position in the object-list frame (baseline object if present, else candidate)
geometry_msgs/Point position

# Rotated BEV IoU of the matched pair (0 if unmatched; best overlap for DUPLICATE_SPLIT / MERGE)
float64 iou_bev

# Signed residuals candidate - baseline of a matched pair (NaN if unmatched)
float64 dx             # [m] in the object-list frame
float64 dy             # [m] in the object-list frame
float64 d_lon          # [m] along the heading of the baseline object
float64 d_lat          # [m] across the heading of the baseline object (positive = left)
float64 dz             # [m]
float64 dl_rel         # relative length difference (l_c - l_b) / l_b
float64 dw_rel         # relative width difference
float64 dh_rel         # relative height difference
float64 dyaw           # [rad] wrapped to [-pi, pi]
float64 d_confidence   # existence probability difference

# Temporal confirmation state (M-of-N, only for BASELINE_ONLY / CANDIDATE_ONLY / CLASSIFICATION)
uint8 persistence_hits  # number of frames with this discrepancy within the last N frames
bool confirmed          # persistence_hits >= M
