import 'package:pos_barcodes/pos_barcodes.dart';
import 'package:test/test.dart';

void main() {
  group('BarcodeConfig', () {
    test('has sensible defaults', () {
      const config = BarcodeConfig();
      expect(config.symbology, equals(BarcodeSymbology.code128));
      expect(config.paperSize, equals(PaperSize.receipt80));
      expect(config.barcodeWidth, equals(50));
      expect(config.barcodeHeight, equals(25));
      expect(config.quietZone, equals(2));
      expect(config.dpi, equals(203));
      expect(config.printSpeed, equals(4));
      expect(config.gap, equals(2));
    });

    test('copyWith replaces specified fields', () {
      const original = BarcodeConfig();
      final updated = original.copyWith(
        symbology: BarcodeSymbology.ean13,
        barcodeWidth: 60,
        dpi: 300,
      );
      expect(updated.symbology, equals(BarcodeSymbology.ean13));
      expect(updated.barcodeWidth, equals(60));
      expect(updated.dpi, equals(300));
      expect(updated.barcodeHeight, equals(25)); // unchanged
    });

    test('mmToDots converts correctly at 203 DPI', () {
      const config = BarcodeConfig(dpi: 203);
      // 25.4mm = 1 inch = 203 dots at 203 DPI
      expect(config.mmToDots(25.4), equals(203));
    });

    test('mmToDots converts correctly at 300 DPI', () {
      const config = BarcodeConfig(dpi: 300);
      expect(config.mmToDots(25.4), equals(300));
    });

    test('equality holds for identical values', () {
      const a = BarcodeConfig(
        symbology: BarcodeSymbology.ean13,
        barcodeWidth: 60,
      );
      const b = BarcodeConfig(
        symbology: BarcodeSymbology.ean13,
        barcodeWidth: 60,
      );
      expect(a, equals(b));
    });

    test('inequality holds for different values', () {
      const a = BarcodeConfig(barcodeWidth: 40);
      const b = BarcodeConfig(barcodeWidth: 80);
      expect(a == b, isFalse);
    });
  });

  group('PaperSize', () {
    test('receipt58 has correct dimensions', () {
      expect(PaperSize.receipt58.widthMm, equals(58));
      expect(PaperSize.receipt58.heightMm, equals(200));
    });

    test('receipt80 has correct dimensions', () {
      expect(PaperSize.receipt80.widthMm, equals(80));
      expect(PaperSize.receipt80.heightMm, equals(200));
    });

    test('label4x6 has correct dimensions', () {
      expect(PaperSize.label4x6.widthMm, equals(101.6));
      expect(PaperSize.label4x6.heightMm, equals(152.4));
    });

    test('square creates equal width and height', () {
      const size = PaperSize.square(100);
      expect(size.widthMm, equals(100));
      expect(size.heightMm, equals(100));
    });
  });

  group('BarcodeSymbology', () {
    test('tsplCode returns correct TSPL strings', () {
      expect(BarcodeSymbology.ean13.tsplCode, equals('EAN13'));
      expect(BarcodeSymbology.code128.tsplCode, equals('128'));
      expect(BarcodeSymbology.qrCode.tsplCode, equals('QR_CODE'));
    });

    test('labels are human-readable', () {
      expect(BarcodeSymbology.ean13.label, equals('EAN-13'));
      expect(BarcodeSymbology.code128.label, equals('Code 128'));
      expect(BarcodeSymbology.qrCode.label, equals('QR Code'));
    });
  });

  group('PrintDensity', () {
    test('fromValue returns correct density', () {
      expect(PrintDensity.fromValue(0), equals(PrintDensity.lightest));
      expect(PrintDensity.fromValue(8), equals(PrintDensity.defaultDensity));
      expect(PrintDensity.fromValue(15), equals(PrintDensity.darkest));
    });

    test('fromValue returns default for unknown values', () {
      expect(PrintDensity.fromValue(99), equals(PrintDensity.defaultDensity));
    });
  });

  group('BarcodeRotation', () {
    test('degrees are correct', () {
      expect(BarcodeRotation.zero.degrees, equals(0));
      expect(BarcodeRotation.ninety.degrees, equals(90));
      expect(BarcodeRotation.oneEighty.degrees, equals(180));
      expect(BarcodeRotation.twoSeventy.degrees, equals(270));
    });
  });

  group('TextPosition', () {
    test('tsplValue returns correct values', () {
      expect(TextPosition.none.tsplValue, equals(0));
      expect(TextPosition.bottom.tsplValue, equals(2));
      expect(TextPosition.top.tsplValue, equals(2));
    });
  });

  group('Margins', () {
    test('all creates uniform margins', () {
      const margins = Margins.all(5);
      expect(margins.top, equals(5));
      expect(margins.bottom, equals(5));
      expect(margins.left, equals(5));
      expect(margins.right, equals(5));
    });

    test('equality holds for identical values', () {
      const a = Margins(top: 1, bottom: 2, left: 3, right: 4);
      const b = Margins(top: 1, bottom: 2, left: 3, right: 4);
      expect(a, equals(b));
    });
  });
}
