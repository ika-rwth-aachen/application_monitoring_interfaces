# Discrepancy category of a single object, following the TIDE error taxonomy adapted to
# model-vs-model comparison (baseline = reference). Without ground truth neither model is
# "correct", hence baseline-only / candidate-only instead of FN / FP.

uint8 AGREEMENT=0        # matched, IoU >= iou_fg, same class
uint8 LOCALIZATION=1     # matched, iou_bg <= IoU < iou_fg, same class
uint8 CLASSIFICATION=2   # matched, IoU >= iou_bg, different class
uint8 DUPLICATE_SPLIT=3  # unmatched candidate overlapping an already matched baseline object
uint8 MERGE=4            # unmatched baseline overlapping an already matched candidate object
uint8 BASELINE_ONLY=5    # baseline object without counterpart (potential candidate miss)
uint8 CANDIDATE_ONLY=6   # candidate object without counterpart (potential candidate ghost)

uint8 NUM_CATEGORIES=7

uint8 value
