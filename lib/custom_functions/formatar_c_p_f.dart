

String? formatarCPF(String? cpf) {
  if (cpf == null || cpf.trim().isEmpty) {
    return '';
  }

  final numeros = cpf.replaceAll(RegExp(r'\D'), '');

  if (numeros.length != 11) {
    return cpf;
  }

  return '${numeros.substring(0, 3)}.'
      '${numeros.substring(3, 6)}.'
      '${numeros.substring(6, 9)}-'
      '${numeros.substring(9, 11)}';
}
