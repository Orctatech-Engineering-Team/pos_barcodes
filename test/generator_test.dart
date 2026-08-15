import 'package:pos_barcodes/pos_barcodes.dart';
import 'package:test/test.dart';

void main() {
  group('Ean13Generator', () {
    test('generates correct EAN-13 payload', () {
      final gen = Ean13Generator();
      final payload = gen.generate('00142');
      expect(payload.length, equals(13));
      expect(payload, startsWith('00000000014'));
    });

    test('pads short PLU with leading zeros', () {
      final gen = Ean13Generator();
      final payload = gen.generate('7');
      expect(payload.length, equals(13));
      expect(payload, startsWith('00000000000'));
    });

    test('validates numeric input', () {
      final gen = Ean13Generator();
      expect(gen.validate('12345'), isTrue);
      expect(gen.validate('00142'), isTrue);
      expect(gen.validate(''), isFalse);
      expect(gen.validate('abc'), isFalse);
      expect(gen.validate('1234567890123'), isFalse); // 13 digits > 12
    });

    test('calculates correct check digit', () {
      final gen = Ean13Generator();
      final payload = gen.generate('142');
      final base = payload.substring(0, 12);
      final checkDigit = int.parse(payload[12]);
      expect(checkDigit, equals(Ean13Generator.checkDigit(base)));
    });

    test('throws on invalid input', () {
      final gen = Ean13Generator();
      expect(() => gen.generate(''), throwsA(isA<ArgumentError>()));
      expect(() => gen.generate('abc'), throwsA(isA<ArgumentError>()));
    });
  });

  group('Code128Generator', () {
    test('passes through PLU string', () {
      final gen = Code128Generator();
      expect(gen.generate('00142'), equals('00142'));
      expect(gen.generate('ABC-123'), equals('ABC-123'));
    });

    test('validates printable ASCII input', () {
      final gen = Code128Generator();
      expect(gen.validate('12345'), isTrue);
      expect(gen.validate('ABC-123'), isTrue);
      expect(gen.validate('Hello World'), isTrue);
      expect(gen.validate(''), isFalse);
      expect(gen.validate('a' * 81), isFalse); // too long
    });

    test('throws on invalid input', () {
      final gen = Code128Generator();
      expect(() => gen.generate(''), throwsA(isA<ArgumentError>()));
    });
  });

  group('QrCodeGenerator', () {
    test('passes through PLU string by default', () {
      final gen = QrCodeGenerator();
      expect(gen.generate('00142'), equals('00142'));
    });

    test('wraps PLU in structured format when configured', () {
      final gen = QrCodeGenerator(structured: true);
      expect(gen.generate('00142'), equals('PLU:00142'));
    });

    test('validates non-empty input', () {
      final gen = QrCodeGenerator();
      expect(gen.validate('12345'), isTrue);
      expect(gen.validate(''), isFalse);
    });

    test('throws on invalid input', () {
      final gen = QrCodeGenerator();
      expect(() => gen.generate(''), throwsA(isA<ArgumentError>()));
    });
  });
}
