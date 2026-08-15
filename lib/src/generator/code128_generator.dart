import 'barcode_generator.dart';

/// Generates Code 128 barcode payloads.
///
/// Code 128 supports the full ASCII character set. This generator
/// passes the PLU string directly, as Code 128 handles variable-length
/// alphanumeric data natively.
class Code128Generator implements BarcodeGenerator {
  /// Creates a Code 128 generator.
  const Code128Generator();

  @override
  String generate(String plu) {
    if (!validate(plu)) {
      throw ArgumentError.value(plu, 'plu', 'Invalid Code 128 PLU');
    }
    return plu;
  }

  @override
  bool validate(String plu) {
    if (plu.isEmpty) return false;
    // Code 128 supports full ASCII, but for POS we restrict to printable chars
    if (plu.length > 80) return false; // practical limit
    return RegExp(r'^[\x20-\x7E]+$').hasMatch(plu);
  }
}
