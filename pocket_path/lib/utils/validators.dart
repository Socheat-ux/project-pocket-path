double? parseAmount(String input) {
  final v = double.tryParse(input.trim());
  if (v == null || v.isNaN || v.isInfinite || v <= 0) return null;
  return v;
}

bool isValidTitle(String t) => t.trim().isNotEmpty;