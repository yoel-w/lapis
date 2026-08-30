/// Standard sizes the hold-and-drag gesture snaps through.
const standardFontSizes = <double>[12, 14, 16, 18, 20, 24, 28, 32, 36, 40, 48];

const minCustomFontSize = 8.0;
const maxCustomFontSize = 96.0;

/// Index of the standard size closest to [value] (used to pick up a drag
/// from whatever size is currently active, including a custom one).
int nearestFontSizeIndex(double value) {
  var closestIndex = 0;
  var closestDiff = double.infinity;
  for (var i = 0; i < standardFontSizes.length; i++) {
    final diff = (standardFontSizes[i] - value).abs();
    if (diff < closestDiff) {
      closestDiff = diff;
      closestIndex = i;
    }
  }
  return closestIndex;
}
