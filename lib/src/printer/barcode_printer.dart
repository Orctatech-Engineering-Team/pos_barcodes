import '../config/barcode_config.dart';

/// Abstract interface for barcode printers.
///
/// Implementations handle the actual communication with physical printers.
/// The library provides [TsplPrinter] for TSC-compatible thermal printers.
abstract class BarcodePrinter {
  /// Prints a barcode with the given [config] and [payload].
  ///
  /// [config] contains all layout and print settings.
  /// [payload] is the encoded barcode data from a [BarcodeGenerator].
  ///
  /// Returns a [PrintResult] indicating success or failure.
  Future<PrintResult> print(BarcodeConfig config, String payload);

  /// Sends raw commands to the printer.
  ///
  /// Useful for custom commands or maintenance tasks.
  Future<void> sendRaw(String commands);

  /// Tests the connection to the printer.
  ///
  /// Returns `true` if the printer is reachable and ready.
  Future<bool> testConnection();

  /// Closes the connection to the printer.
  Future<void> close();
}

/// Result of a print operation.
class PrintResult {
  /// Creates a print result.
  const PrintResult({
    required this.success,
    this.message,
    this.bytesSent,
  });

  /// Creates a successful result.
  const PrintResult.success({int? bytesSent})
      : success = true,
        message = null,
        this.bytesSent = bytesSent;

  /// Creates a failure result.
  const PrintResult.failure(String message)
      : success = false,
        message = message,
        bytesSent = null;

  /// Whether the print operation succeeded.
  final bool success;

  /// An optional message (error details on failure).
  final String? message;

  /// The number of bytes sent to the printer.
  final int? bytesSent;

  @override
  String toString() => success
      ? 'PrintResult.success(bytesSent: $bytesSent)'
      : 'PrintResult.failure($message)';
}
