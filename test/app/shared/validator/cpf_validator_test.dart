import 'package:flutter_test/flutter_test.dart';

class CpfValidator {
  // ignore: strict_top_level_inference
  String? validate(String? cpf) {
    if (cpf == null || cpf == '') {
      return 'CPF é obrigatório';
    }
    final cpfRegex = RegExp(
      r'^\d{3}\.\d{3}\.\d{3}\-\d{2}$',
    );
    if (cpfRegex.hasMatch(cpf)) {
      return 'CPF válido';
    }
    if (cpf.contains(RegExp(r'[A-Z]'))) {
      return 'Formato inválido';
    }

    return null;
  }
}

void main() {
  late CpfValidator cpfValidator;

  setUp(() {
    cpfValidator = CpfValidator();
  });
  group(
    'Validação de CPF',
    () {
      test(
        'deve retornar uma mensagem de erro caso o cpf seja nulo',
        () {
          final result = cpfValidator.validate(null);
          expect(result, equals('CPF é obrigatório'));
        },
      );
      test(
        'deve retornar uma mensagem de erro caso o cpf seja nulo',
        () {
          final result = cpfValidator.validate('');
          expect(result, equals('CPF é obrigatório'));
        },
      );
      test(
        'deve retornar uma mensagem de erro caso o cpf seja nulo',
        () {
          final result = cpfValidator.validate('');
          expect(result, equals('CPF é obrigatório'));
        },
      );
      test(
        'deve retornar uma mensagem de sucesso caso o cpf seja válido',
        () {
          final result = cpfValidator.validate('123.456.789-00');
          expect(result, equals('CPF válido'));
        },
      );
      test(
        'deve retornar uma mensagem de erro caso o cpf tenha tenha letras',
        () {
          final result = cpfValidator.validate('a11.48A.952-FE');
          expect(result, equals('Formato inválido'));
        },
      );
    },
  );
}
