/// Print darkness density for thermal printers.
///
/// Values range from 0 (lightest) to 15 (darkest).
/// Default is 8.
enum PrintDensity {
  /// Lightest (0).
  lightest(0),

  /// Light (2).
  light(2),

  /// Medium-light (4).
  mediumLight(4),

  /// Medium (6).
  medium(6),

  /// Default (8).
  defaultDensity(8),

  /// Medium-dark (10).
  mediumDark(10),

  /// Dark (12).
  dark(12),

  /// Very dark (14).
  veryDark(14),

  /// Darkest (15).
  darkest(15);

  const PrintDensity(this.value);

  /// The TSPL density value (0–15).
  final int value;

  /// Human-readable label for UI display.
  String get label => switch (this) {
    lightest => 'Lightest (0)',
    light => 'Light (2)',
    mediumLight => 'Medium-Light (4)',
    medium => 'Medium (6)',
    defaultDensity => 'Default (8)',
    mediumDark => 'Medium-Dark (10)',
    dark => 'Dark (12)',
    veryDark => 'Very Dark (14)',
    darkest => 'Darkest (15)',
  };

  /// Creates a [PrintDensity] from an integer value.
  ///
  /// Returns the closest predefined density, or [defaultDensity] if
  /// the value is out of range.
  static PrintDensity fromValue(int value) {
    return PrintDensity.values.firstWhere(
      (d) => d.value == value,
      orElse: () => defaultDensity,
    );
  }
}
