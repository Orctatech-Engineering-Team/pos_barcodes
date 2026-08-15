import 'barcode_generator.dart';

/// Generates QR Code payloads.
///
/// QR codes can encode up to 4,296 alphanumeric characters.
/// This generator passes the PLU string directly, optionally
/// wrapped in a structured format.
class QrCodeGenerator implements BarcodeGenerator {
  /// Creates a QR Code generator.
  ///
  /// If [structured] is `true`, the payload is formatted as
  /// `PLU:xxxxx` for easier parsing by the POS system.
  const QrCodeGenerator({this.structured = false});

  /// Whether to use structured PLU format.
  final bool structured;

  @override
  String generate(String plu) {
    if (!validate(plu)) {
      throw ArgumentError.value(plu, 'plu', 'Invalid QR Code PLU');
    }
    return structured ? 'PLU:$plu' : plu;
  }

  @override
  bool validate(String plu) {
    if (plu.isEmpty) return false;
    if (plu.length > 2000) return false; // practical limit
    return true;
  }
}
