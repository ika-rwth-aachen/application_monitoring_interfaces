# Machine-readable description of a recording trigger decision of the ShadowModeEvaluatorRule.
# Suppressed triggers (cooldown / budget) are published as well to make suppression measurable.

uint8 ACUTE=0       # newly confirmed persistent local discrepancy
uint8 SYSTEMATIC=1  # CUSUM alarm on a frame-level channel
uint8 POINT=2       # single frame with extreme discrepancy score (optional)
uint8 trigger_class

uint8 MORPH_POINT=0
uint8 MORPH_PERSISTENT_LOCAL=1
uint8 MORPH_SYSTEMATIC=2
uint8 MORPH_COMMON_MODE=3
uint8 morphology

# Category that caused (ACUTE) or contributes most (SYSTEMATIC / POINT) to the trigger
DiscrepancyCategory dominant_category

# Monitored channel that alarmed (SYSTEMATIC): "discrepancy_score", "baseline_only_rate", "mean_offset"
string channel

# Frame discrepancy score D_t at trigger time
float64 score

# CUSUM statistic and alarm threshold of the alarming channel (SYSTEMATIC only)
float64 cusum_statistic
float64 cusum_threshold

# Objects that caused the trigger (ACUTE only)
ObjectDiscrepancy[] objects

# Recording ID sent to the target clients (empty if suppressed)
string recording_id

bool suppressed
string suppression_reason  # "cooldown" | "budget" | ""

# Remaining recording budget [s] after this decision
float64 budget_remaining_s
