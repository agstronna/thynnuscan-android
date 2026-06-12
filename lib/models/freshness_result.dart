class FreshnessResult {
  // =====================================================
  // PROPERTIES
  // =====================================================

  final String freshnessLabel;

  final double freshnessScore;

  final double estimatedHours;

  // =====================================================
  // CONSTRUCTOR
  // =====================================================

  const FreshnessResult({
    required this.freshnessLabel,
    required this.freshnessScore,
    required this.estimatedHours,
  });

  // =====================================================
  // COPY WITH
  // =====================================================

  FreshnessResult copyWith({
    String? freshnessLabel,
    double? freshnessScore,
    double? estimatedHours,
  }) {
    return FreshnessResult(
      freshnessLabel:
          freshnessLabel ??
          this.freshnessLabel,

      freshnessScore:
          freshnessScore ??
          this.freshnessScore,

      estimatedHours:
          estimatedHours ??
          this.estimatedHours,
    );
  }

  // =====================================================
  // TO MAP
  // =====================================================

  Map<String, dynamic> toMap() {
    return {
      'freshnessLabel': freshnessLabel,
      'freshnessScore': freshnessScore,
      'estimatedHours': estimatedHours,
    };
  }

  // =====================================================
  // FROM MAP
  // =====================================================

  factory FreshnessResult.fromMap(
    Map<String, dynamic> map,
  ) {
    return FreshnessResult(
      freshnessLabel:
          map['freshnessLabel'] ?? '',

      freshnessScore:
          (map['freshnessScore'] ?? 0)
              .toDouble(),

      estimatedHours:
          (map['estimatedHours'] ?? 0)
              .toDouble(),
    );
  }

  // =====================================================
  // DEBUG PRINT
  // =====================================================

  @override
  String toString() {
    return '''
FreshnessResult(
  freshnessLabel: $freshnessLabel,
  freshnessScore: $freshnessScore,
  estimatedHours: $estimatedHours
)
''';
  }
}