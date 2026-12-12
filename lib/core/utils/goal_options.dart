/// One list of goals / coach specialties for onboarding and profile editing.
///
/// Onboarding saved "Post partum recovery" while the profile sheet offered
/// "Postpartum recovery" (and the coach sheet didn't offer it at all), so a
/// saved goal matched no chip and could never be removed. Every screen now
/// uses this list, and [normalizeGoals] maps old spellings.
const List<String> kGoalOptions = [
  'Weight gain',
  'Weight loss',
  'Improve physical health',
  'Postpartum recovery',
  'Improve physique',
  'Reducing stress',
  'Improving mood',
  'Sleep tracking',
  'Progress tracking',
  'Workout consistency',
  'Nutrition planning',
  'Increasing motivation',
  'Accountability',
];

const Map<String, String> _legacyNames = {
  'post partum recovery': 'Postpartum recovery',
  'post-partum recovery': 'Postpartum recovery',
  'postpartum recovery': 'Postpartum recovery',
};

String normalizeGoal(String goal) {
  final key = goal.trim().toLowerCase();
  if (_legacyNames.containsKey(key)) return _legacyNames[key]!;
  for (final option in kGoalOptions) {
    if (option.toLowerCase() == key) return option;
  }
  return goal.trim();
}

/// Returns a new, growable, de-duplicated list (never the caller's list:
/// lists from freezed entities are unmodifiable and threw on `add`).
List<String> normalizeGoals(Iterable<String> goals) {
  final out = <String>[];
  for (final g in goals) {
    if (g.trim().isEmpty) continue;
    final n = normalizeGoal(g);
    if (!out.contains(n)) out.add(n);
  }
  return out;
}

/// Options to show in a picker: the standard list plus any saved value that
/// isn't in it, so every saved goal can still be deselected.
List<String> goalOptionsWith(Iterable<String> saved) => [
  ...kGoalOptions,
  for (final g in normalizeGoals(saved))
    if (!kGoalOptions.contains(g)) g,
];
