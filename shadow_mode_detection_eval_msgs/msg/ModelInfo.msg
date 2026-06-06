# Metadata describing a single ML model used in shadow-mode evaluation.
# All fields are optional – leave empty if not applicable.

# Human-readable model name / architecture identifier (e.g. "centerpoint_lidar")
string name

# Version string: semver, date-stamp, or artifact tag (e.g. "2.3.1", "2025-06-01")
string version

# Specific weight file, checkpoint, or artifact ID for exact reproducibility
# (e.g. "epoch_060_mAP_0.712", "run-abc123/model.onnx")
string checkpoint

# Free-form description for any metadata that does not fit the fields above
# (e.g. training dataset, backend, quantisation level)
string description
