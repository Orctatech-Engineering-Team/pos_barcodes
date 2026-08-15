/// Barcode rotation angles.
enum BarcodeRotation {
  /// No rotation (default).
  zero(0),

  /// 90 degrees clockwise.
  ninety(90),

  /// 180 degrees.
  oneEighty(180),

  /// 270 degrees clockwise (90 counter-clockwise).
  twoSeventy(270);

  const BarcodeRotation(this.degrees);

  /// The rotation angle in degrees.
  final int degrees;

  /// Human-readable label for UI display.
  String get label => switch (this) {
    zero => '0°',
    ninety => '90°',
    oneEighty => '180°',
    twoSeventy => '270°',
  };
}

/// Position for human-readable text relative to the barcode.
enum TextPosition {
  /// No human-readable text.
  none,

  /// Text below the barcode (default for most symbologies).
  bottom,

  /// Text above the barcode.
  top;

  /// TSPL human-readable value.
  int get tsplValue => switch (this) {
    none => 0,
    bottom => 2, // center-aligned below
    top => 2, // center-aligned above (TSPL handles via rotation)
  };

  /// Human-readable label for UI display.
  String get label => switch (this) {
    none => 'None',
    bottom => 'Bottom',
    top => 'Top',
  };
}
