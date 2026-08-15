/// Supported barcode symbologies.
enum BarcodeSymbology {
  /// EAN-13: 13-digit retail barcode.
  ean13,

  /// Code 128: High-density alphanumeric (logistics, inventory).
  code128,

  /// QR Code: 2D matrix (URLs, larger data).
  qrCode;

  /// TSPL code type string for this symbology.
  String get tsplCode => switch (this) {
    ean13 => 'EAN13',
    code128 => '128',
    qrCode => 'QR_CODE',
  };

  /// Human-readable label for UI display.
  String get label => switch (this) {
    ean13 => 'EAN-13',
    code128 => 'Code 128',
    qrCode => 'QR Code',
  };
}
