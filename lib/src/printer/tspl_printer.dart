import 'dart:convert';
import 'dart:io';

import '../config/barcode_config.dart';
import 'barcode_printer.dart';

/// TSPL (TSC Printer Language) barcode printer implementation.
///
/// Communicates with TSC-compatible thermal label printers over TCP/IP.
/// Supports all TSPL barcode commands and printer configuration.
class TsplPrinter implements BarcodePrinter {
  /// Creates a TSPL printer connected to [host]:[port].
  ///
  /// [timeout] is the connection timeout in seconds (default: 5).
  TsplPrinter({
    required this.host,
    this.port = 9100,
    this.timeout = 5,
  });

  /// The printer's IP address or hostname.
  final String host;

  /// The printer's port (default: 9100).
  final int port;

  /// Connection timeout in seconds.
  final int timeout;

  Socket? _socket;

  @override
  Future<PrintResult> print(BarcodeConfig config, String payload) async {
    try {
      final commands = _buildCommands(config, payload);
      final bytes = utf8.encode(commands);

      await _ensureConnected();
      _socket!.add(bytes);
      await _socket!.flush();

      return PrintResult.success(bytesSent: bytes.length);
    } catch (e) {
      return PrintResult.failure(e.toString());
    }
  }

  @override
  Future<void> sendRaw(String commands) async {
    await _ensureConnected();
    _socket!.add(utf8.encode(commands));
    await _socket!.flush();
  }

  @override
  Future<bool> testConnection() async {
    try {
      await _ensureConnected();
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> close() async {
    await _socket?.close();
    _socket = null;
  }

  Future<void> _ensureConnected() async {
    if (_socket != null) return;
    _socket = await Socket.connect(host, port,
        timeout: Duration(seconds: timeout));
  }

  /// Builds the complete TSPL command string for a barcode print.
  String _buildCommands(BarcodeConfig config, String payload) {
    final buffer = StringBuffer();

    // Paper setup
    buffer.writeln(_sizeCommand(config));
    buffer.writeln(_gapCommand(config));
    buffer.writeln('SPEED ${config.printSpeed}');
    buffer.writeln('DENSITY ${config.printDensity.value}');
    buffer.writeln('DIRECTION 0');
    buffer.writeln('REFERENCE 0,0');
    buffer.writeln('CLS');

    // Calculate position (centered with margins)
    final xDots = config.mmToDots(config.margins.left + config.quietZone);
    final yDots = config.mmToDots(config.margins.top + config.quietZone);

    // Barcode command
    buffer.writeln(_barcodeCommand(config, xDots, yDots, payload));

    // Print
    buffer.writeln('PRINT 1,1');

    return buffer.toString();
  }

  /// Generates the SIZE command.
  String _sizeCommand(BarcodeConfig config) {
    final w = config.paperSize.widthMm.toStringAsFixed(1);
    final h = config.paperSize.heightMm.toStringAsFixed(1);
    return 'SIZE $w mm,$h mm';
  }

  /// Generates the GAP command.
  String _gapCommand(BarcodeConfig config) {
    return 'GAP ${config.gap} mm,0';
  }

  /// Generates the BARCODE command.
  String _barcodeCommand(
    BarcodeConfig config,
    int x,
    int y,
    String payload,
  ) {
    final codeType = config.symbology.tsplCode;
    final height = config.mmToDots(config.barcodeHeight);
    final hr = config.humanReadable.tsplValue;
    final rotation = config.rotation.degrees;
    final narrow = config.mmToDots(0.25); // 0.25mm default narrow bar
    final wide = config.mmToDots(0.5); // 0.5mm default wide bar

    return 'BARCODE $x,$y,"$codeType",$height,$hr,$rotation,$narrow,$wide,"$payload"';
  }

  /// Generates a QR code command (for 2D barcodes).
  String qrCodeCommand(BarcodeConfig config, int x, int y, String payload) {
    final level = 'M'; // Medium error correction
    final rotation = config.rotation.degrees;
    return 'QRCODE $x,$y,"$level",$rotation,8,"$payload"';
  }

  /// Generates a text command.
  String textCommand(int x, int y, String font, int rotation, String text) {
    return 'TEXT $x,$y,"$font",$rotation,1,1,"$text"';
  }

  /// Generates a box command.
  String boxCommand(int x1, int y1, int x2, int y2, {int thickness = 2}) {
    return 'BOX $x1,$y1,$x2,$y2,$thickness';
  }
}
