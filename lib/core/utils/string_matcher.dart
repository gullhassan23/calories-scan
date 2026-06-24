class StringMatcher {
  StringMatcher._();

  static double similarity(String a, String b) {
    final s1 = _normalize(a);
    final s2 = _normalize(b);
    if (s1.isEmpty || s2.isEmpty) return 0;
    if (s1 == s2) return 1;
    if (s1.contains(s2) || s2.contains(s1)) return 0.85;

    final words1 = s1.split(' ').where((w) => w.length > 2).toSet();
    final words2 = s2.split(' ').where((w) => w.length > 2).toSet();
    if (words1.isEmpty || words2.isEmpty) return 0;

    final intersection = words1.intersection(words2).length;
    final union = words1.union(words2).length;
    return intersection / union;
  }

  static String _normalize(String input) =>
      input.toLowerCase().replaceAll(RegExp(r'[^a-z0-9\s]'), ' ').trim();
}
