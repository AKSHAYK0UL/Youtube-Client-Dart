/// The type of JavaScript challenge to solve.
enum JSChallengeType {
  /// The n-parameter throttling challenge.
  n,

  /// The signature cipher challenge.
  sig,
}

/// Abstract base class for solving YouTube JavaScript challenges.
abstract class BaseJSChallengeSolver {
  /// Solves a single [challenge] of [type] using the player script at [sourceUrl].
  Future<String> solve(String sourceUrl, JSChallengeType type, String challenge);

  /// Solves multiple challenges in bulk.
  /// Returns a map of challenge value -> solved value.
  Future<Map<String, String?>> solveBulk(
    String sourceUrl,
    Map<JSChallengeType, List<String>> challenges,
  );
}
