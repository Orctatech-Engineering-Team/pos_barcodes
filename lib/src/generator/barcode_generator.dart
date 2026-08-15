/// Abstract interface for barcode payload generators.
///
/// Each generator takes a raw PLU/item ID and produces a payload string
/// suitable for the target barcode symbology.
abstract class BarcodeGenerator {
  /// Generates a barcode payload from the given [plu] string.
  ///
  /// The [plu] is the raw item identifier (e.g., "00142").
  /// Returns the encoded payload string ready for printing.
  String generate(String plu);

  /// Validates whether the given [plu] is valid for this symbology.
  ///
  /// Returns `true` if the PLU can be encoded, `false` otherwise.
  bool validate(String plu);
}
