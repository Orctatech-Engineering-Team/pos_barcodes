/// A pure Dart library for generating and printing barcodes on POS thermal
/// printers.
///
/// ## Quick Start
///
/// ```dart
/// import 'package:pos_barcodes/pos_barcodes.dart';
///
/// // 1. Configure
/// final config = BarcodeConfig(
///   symbology: BarcodeSymbology.code128,
///   paperSize: PaperSize.mm(100, 150),
///   barcodeWidth: 50,
///   barcodeHeight: 25,
/// );
///
/// // 2. Generate payload
/// final generator = Code128Generator();
/// final payload = generator.generate('00142');
///
/// // 3. Print
/// final printer = TsplPrinter(host: '192.168.1.100');
/// await printer.print(config, payload);
/// ```
library pos_barcodes;

// Config
export 'src/config/barcode_config.dart';
export 'src/config/barcode_enums.dart';
export 'src/config/barcode_symbology.dart';
export 'src/config/paper_size.dart';
export 'src/config/print_density.dart';

// Generators
export 'src/generator/barcode_generator.dart';
export 'src/generator/code128_generator.dart';
export 'src/generator/ean13_generator.dart';
export 'src/generator/qr_code_generator.dart';

// Printers
export 'src/printer/barcode_printer.dart';
export 'src/printer/tspl_printer.dart';
