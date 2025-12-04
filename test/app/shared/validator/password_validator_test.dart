import 'package:flutter_test/flutter_test.dart';
import 'package:testes_unitarios_tdd/app/shared/validators/password_validator.dart';

void main() {
  late PasswordValidator passwordValidator;

  setUp(() {
    passwordValidator = PasswordValidator();
  });
  group(
    'validação de senha',
    () {
      test(
        'deve retornar uma mensagem de erro caso a senha seja nula',
        () {
          final result = passwordValidator.validate(null);
          expect(result, equals('A senha é obrigatória'));
        },
      );
      test(
        'deve retornar uma mensagem de erro caso a senha seja vazia',
        () {
          final result = passwordValidator.validate('');
          expect(result, equals('A senha é obrigatória'));
        },
      );
      test(
        'deve retornar uma mensagem de erro caso a senha seja fraca',
        () {
          final result = passwordValidator.validate('abc123');
          expect(result, equals('Senha fraca!'));
        },
      );
      // Senha forte deve conter:
      // - No mínimo 8 caracteres
      // - Números
      // - Letras maiúsculas e minúsculas
      // - Caracteres especiais
      test(
        'Deve retornar uma mensagem de sucesso caso a senha seja forte',
        () {
          final result = passwordValidator.validate('Crm@1234');
          expect(result, equals('Senha forte!'));
        },
      );
    },
  );
}
