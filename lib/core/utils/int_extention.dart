extension Xint on int {
  String formatNumber() {
    if (this >= 1_000_000_000) {
      return '${(this / 1_000_000_000).toStringAsFixed(1)}B';
    } else if (this >= 1_000_000) {
      return '${(this / 1_000_000).toStringAsFixed(1)}M';
    } else if (this >= 1_000) {
      return '${(this / 1_000).toStringAsFixed(1)}K';
    } else {
      return toString();
    }
  }
}
