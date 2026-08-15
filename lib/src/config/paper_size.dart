/// Paper size definition in millimetres.
class PaperSize {
  /// Creates a paper size with the given [widthMm] and [heightMm].
  const PaperSize(this.widthMm, this.heightMm);

  /// Creates a square paper size with the given [sizeMm].
  const PaperSize.square(double sizeMm) : this(sizeMm, sizeMm);

  /// 58 mm receipt roll (height is dynamic, use a large value).
  static const receipt58 = PaperSize(58, 200);

  /// 80 mm receipt roll (height is dynamic, use a large value).
  static const receipt80 = PaperSize(80, 200);

  /// A4 paper (210 × 297 mm).
  static const a4 = PaperSize(210, 297);

  /// A5 paper (148 × 210 mm).
  static const a5 = PaperSize(148, 210);

  /// 4 × 6 inch label (101.6 × 152.4 mm).
  static const label4x6 = PaperSize(101.6, 152.4);

  /// 3 × 2 inch label (76.2 × 50.8 mm).
  static const label3x2 = PaperSize(76.2, 50.8);

  /// The paper width in millimetres.
  final double widthMm;

  /// The paper height in millimetres.
  final double heightMm;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PaperSize &&
          runtimeType == other.runtimeType &&
          widthMm == other.widthMm &&
          heightMm == other.heightMm;

  @override
  int get hashCode => Object.hash(widthMm, heightMm);

  @override
  String toString() => 'PaperSize(${widthMm}×${heightMm}mm)';
}
