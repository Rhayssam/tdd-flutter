class PasswordValidator {
  // ignore: strict_top_level_inference
  String? validate(String? password) {
    if (password == null || password == '') {
      return 'A senha é obrigatória';
    }
    final passwordRegex = RegExp(
      r'^(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*[$*&@#])[0-9a-zA-Z$*&@#]{8,}$',
    );
    if (!passwordRegex.hasMatch(password)) {
      return 'Senha fraca!';
    }
    return 'Senha forte!';
  }
}
