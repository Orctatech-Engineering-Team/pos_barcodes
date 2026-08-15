import 'barcode_enums.dart';
import 'barcode_symbology.dart';
import 'paper_size.dart';
import 'print_density.dart';

/// Margins around the label content in millimetres.
class Margins {
  /// Creates margins with the given values.
  const Margins({
    this.top = 0,
    this.bottom = 0,
    this.left = 0,
    this.right = 0,
  });

  /// Creates uniform margins on all sides.
  const Margins.all(double value)
      : top = value,
        bottom = value,
        left = value,
        right = value;

  /// Top margin in millimetres.
  final double top;

  /// Bottom margin in millimetres.
  final double bottom;

  /// Left margin in millimetres.
  final double left;

  /// Right margin in millimetres.
  final double right;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Margins &&
          runtimeType == other.runtimeType &&
          top == other.top &&
          bottom == other.bottom &&
          left == other.left &&
          right == other.right;

  @override
  int get hashCode => Object.hash(top, bottom, left, right);

  @override
  String toString() => 'Margins(t:$top, b:$bottom, l:$left, r:$right)';
}

/// Immutable barcode print configuration.
class BarcodeConfig {
  /// Creates a configuration with the given parameters.
  const BarcodeConfig({
    this.symbology = BarcodeSymbology.code128,
    this.paperSize = PaperSize.receipt80,
    this.barcodeWidth = 50,
    this.barcodeHeight = 25,
    this.quietZone = 2,
    this.margins = const Margins(),
    this.dpi = 203,
    this.rotation = BarcodeRotation.zero,
    this.humanReadable = TextPosition.bottom,
    this.printDensity = PrintDensity.defaultDensity,
    this.printSpeed = 4,
    this.gap = 2,
  });

  /// Default configuration suitable for an 80 mm receipt.
  static const defaultConfig = BarcodeConfig();

  /// The barcode symbology to render.
  final BarcodeSymbology symbology;

  /// Paper size for print layouts.
  final PaperSize paperSize;

  /// Barcode width in millimetres.
  final double barcodeWidth;

  /// Barcode height in millimetres.
  final double barcodeHeight;

  /// Quiet zone around the barcode in millimetres.
  final double quietZone;

  /// Margins around the label content.
  final Margins margins;

  /// Printer resolution in DPI (203, 300, or 600).
  final int dpi;

  /// Barcode rotation angle.
  final BarcodeRotation rotation;

  /// Position for human-readable text.
  final TextPosition humanReadable;

  /// Print darkness density (0–15).
  final PrintDensity printDensity;

  /// Print speed in inches per second.
  final int printSpeed;

  /// Gap between labels in millimetres.
  final double gap;

  /// Returns a copy with the given fields replaced.
  BarcodeConfig copyWith({
    BarcodeSymbology? symbology,
    PaperSize? paperSize,
    double? barcodeWidth,
    double? barcodeHeight,
    double? quietZone,
    Margins? margins,
    int? dpi,
    BarcodeRotation? rotation,
    TextPosition? humanReadable,
    PrintDensity? printDensity,
    int? printSpeed,
    double? gap,
  }) {
    return BarcodeConfig(
      symbology: symbology ?? this.symbology,
      paperSize: paperSize ?? this.paperSize,
      barcodeWidth: barcodeWidth ?? this.barcodeWidth,
      barcodeHeight: barcodeHeight ?? this.barcodeHeight,
      quietZone: quietZone ?? this.quietZone,
      margins: margins ?? this.margins,
      dpi: dpi ?? this.dpi,
      rotation: rotation ?? this.rotation,
      humanReadable: humanReadable ?? this.humanReadable,
      printDensity: printDensity ?? this.printDensity,
      printSpeed: printSpeed ?? this.printSpeed,
      gap: gap ?? this.gap,
    );
  }

  /// Converts [mm] to dots at the configured [dpi].
  int mmToDots(double mm) => (mm * dpi / 25.4).round();

  /// Converts [mm] to dots at a specific [dpi].
  static int mmToDotsAt(double mm, int dpi) => (mm * dpi / 25.4).round();

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BarcodeConfig &&
          runtimeType == other.runtimeType &&
          symbology == other.symbology &&
          paperSize == other.paperSize &&
          barcodeWidth == other.barcodeWidth &&
          barcodeHeight == other.barcodeHeight &&
          quietZone == other.quietZone &&
          margins == other.margins &&
          dpi == other.dpi &&
          rotation == other.rotation &&
          humanReadable == other.humanReadable &&
          printDensity == other.printDensity &&
          printSpeed == other.printSpeed &&
          gap == other.gap;

  @override
  int get hashCode => Object.hash(
    symbology,
    paperSize,
    barcodeWidth,
    barcodeHeight,
    quietZone,
    margins,
    dpi,
    rotation,
    humanReadable,
    printDensity,
    printSpeed,
    gap,
  );

  @override
  String toString() =>
      'BarcodeConfig(${symbology.label}, ${paperSize.widthMm}×${paperSize.heightMm}mm, '
      '${barcodeWidth}×${barcodeHeight}mm, ${dpi}dpi)';
}
