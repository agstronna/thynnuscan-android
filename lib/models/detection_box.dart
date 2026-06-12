class DetectionBox {
  // =====================================================
  // PROPERTIES
  // =====================================================

  final String label;

  final double confidence;

  final double left;
  final double top;
  final double right;
  final double bottom;

  // Extra properties for detailed classification and regression
  final String? status;
  final double? estimatedHours;
  final int? statusIndex;

  // =====================================================
  // CONSTRUCTOR
  // =====================================================

  const DetectionBox({
    required this.label,
    required this.confidence,
    required this.left,
    required this.top,
    required this.right,
    required this.bottom,
    this.status,
    this.estimatedHours,
    this.statusIndex,
  });

  // =====================================================
  // WIDTH
  // =====================================================

  double get width => right - left;

  // =====================================================
  // HEIGHT
  // =====================================================

  double get height => bottom - top;

  // =====================================================
  // CENTER X
  // =====================================================

  double get centerX => left + (width / 2);

  // =====================================================
  // CENTER Y
  // =====================================================

  double get centerY => top + (height / 2);

  // =====================================================
  // VALID BOX
  // =====================================================

  bool get isValid =>
      width > 0 &&
      height > 0 &&
      confidence > 0;

  // =====================================================
  // AREA
  // =====================================================

  double get area => width * height;

  // =====================================================
  // COPY WITH
  // =====================================================

  DetectionBox copyWith({
    String? label,
    double? confidence,
    double? left,
    double? top,
    double? right,
    double? bottom,
    String? status,
    double? estimatedHours,
    int? statusIndex,
  }) {
    return DetectionBox(
      label: label ?? this.label,

      confidence:
          confidence ?? this.confidence,

      left: left ?? this.left,

      top: top ?? this.top,

      right: right ?? this.right,

      bottom: bottom ?? this.bottom,

      status: status ?? this.status,

      estimatedHours: estimatedHours ?? this.estimatedHours,

      statusIndex: statusIndex ?? this.statusIndex,
    );
  }

  // =====================================================
  // TO MAP
  // =====================================================

  Map<String, dynamic> toMap() {
    return {
      'label': label,
      'confidence': confidence,
      'left': left,
      'top': top,
      'right': right,
      'bottom': bottom,
      'status': status,
      'estimatedHours': estimatedHours,
      'statusIndex': statusIndex,
    };
  }

  // =====================================================
  // FROM MAP
  // =====================================================

  factory DetectionBox.fromMap(
    Map<String, dynamic> map,
  ) {
    return DetectionBox(
      label: map['label'] ?? '',

      confidence:
          (map['confidence'] ?? 0)
              .toDouble(),

      left:
          (map['left'] ?? 0)
              .toDouble(),

      top:
          (map['top'] ?? 0)
              .toDouble(),

      right:
          (map['right'] ?? 0)
              .toDouble(),

      bottom:
          (map['bottom'] ?? 0)
              .toDouble(),

      status: map['status'] as String?,

      estimatedHours:
          (map['estimatedHours'] ?? 0)
              .toDouble(),

      statusIndex: map['statusIndex'] as int?,
    );
  }

  // =====================================================
  // FROM API MAP
  // =====================================================

  factory DetectionBox.fromApiMap(
    Map<String, dynamic> map,
  ) {
    final bbox = map['bbox'] as Map<String, dynamic>;
    return DetectionBox(
      label: (map['objek'] ?? '').toString().toLowerCase(),
      confidence: ((map['conf'] ?? 0) as num).toDouble() / 100.0,
      left: ((bbox['x1'] ?? 0) as num).toDouble(),
      top: ((bbox['y1'] ?? 0) as num).toDouble(),
      right: ((bbox['x2'] ?? 0) as num).toDouble(),
      bottom: ((bbox['y2'] ?? 0) as num).toDouble(),
      status: map['status'] as String?,
      estimatedHours: ((map['jam'] ?? 0) as num).toDouble(),
      statusIndex: map['idx'] as int?,
    );
  }

  // =====================================================
  // DEBUG STRING
  // =====================================================

  @override
  String toString() {
    return '''
DetectionBox(
  label: $label,
  confidence: $confidence,
  left: $left,
  top: $top,
  right: $right,
  bottom: $bottom,
  status: $status,
  estimatedHours: $estimatedHours,
  statusIndex: $statusIndex
)
''';
  }
}