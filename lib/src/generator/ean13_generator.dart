import 'barcode_generator.dart';

/// Generates EAN-13 barcode payloads.
///
/// EAN-13 requires 12 digits plus a modulo-10 check digit.
/// The input PLU must be 1–12 digits; it is zero-padded on the left
/// to 12 digits, then a check digit is appended.
class Ean13Generator implements BarcodeGenerator {
  /// Creates an EAN-13 generator.
  const Ean13Generator();

  @override
  String generate(String plu) {
    if (!validate(plu)) {
      throw ArgumentError.value(plu, 'plu', 'Invalid EAN-13 PLU');
    }
    final padded = plu.padLeft(12, '0');
    return '$padded${checkDigit(padded)}';
  }

  @override
  bool validate(String plu) {
    if (plu.isEmpty) return false;
    // Must be numeric, 1–12 digits
    if (!RegExp(r'^\d{1,12}$').hasMatch(plu)) return false;
    return true;
  }

  /// Returns the modulo-10 check digit for a 12-digit [base].
  static int checkDigit(String base) {
    if (base.length != 12 || !RegExp(r'^\d{12}$').hasMatch(base)) {
      throw FormatException('Base must be 12 digits', base);
    }
    var sum = 0;
    for (var i = 0; i < base.length; i++) {
      final digit = base.codeUnitAt(i) - 0x30;
      sum += i.isEven ? digit : digit * 3;
    }
    return (10 - sum % 10) % 10;
  }
}
