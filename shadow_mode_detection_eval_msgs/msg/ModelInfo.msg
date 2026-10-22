# Metadata describing a single ML model used in shadow-mode evaluation.
# All fields are optional - leave empty if not applicable.

# Human-readable model name / architecture identifier
string name

# Version string: semver, date-stamp, or artifact tag
string version

# Specific weight file, checkpoint, or artifact ID for exact reproducibility
string checkpoint

# Free-form description for any metadata that does not fit the fields above
string description
