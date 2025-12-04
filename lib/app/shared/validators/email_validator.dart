class EmailValidator {
  String? validate(String? email) {
    if (email == null || email == '') {
      return 'O email é obrigatório';
    }

    final emailRegex = RegExp(r'^[\w-z.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'O email é inválido';
    }
    return null;
  }
}
