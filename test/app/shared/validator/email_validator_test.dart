import 'package:flutter_test/flutter_test.dart';
import 'package:testes_unitarios_tdd/app/shared/validators/email_validator.dart';

void main() {
  late EmailValidator emailValidator;

  setUp(() {
    emailValidator = EmailValidator();
  });
  group(
    'validação de email',
    () {
      test(
        'deve retornar uma mensagem de erro caso o email seja nulo',
        () {
          final result = emailValidator.validate(null);

          expect(result, equals('O email é obrigatório'));
        },
      );
      test(
        'deve retornar uma mensagem de erro caso o email seja vazio',
        () {
          final result = emailValidator.validate('');

          expect(result, equals('O email é obrigatório'));
        },
      );
      test(
        'deve retornar uma mensagem de erro caso o email seja inválido',
        () {
          final result = emailValidator.validate('exemplo');

          expect(result, equals('O email é inválido'));
        },
      );
      test(
        'deve retornar null caso o email seja válido',
        () {
          final result = emailValidator.validate('exemplo@email.com');

          expect(result, isNull);
        },
      );
    },
  );
}
