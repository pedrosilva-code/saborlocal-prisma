

String formatarCelular(String? celular) {
  if (celular == null || celular.trim().isEmpty) {
    return '';
  }

  final numeros = celular.replaceAll(RegExp(r'\D'), '');

  // Celular com 11 dígitos
  if (numeros.length == 11) {
    return '(${numeros.substring(0, 2)}) '
        '${numeros.substring(2, 7)}-'
        '${numeros.substring(7, 11)}';
  }

  // Telefone fixo com 10 dígitos
  if (numeros.length == 10) {
    return '(${numeros.substring(0, 2)}) '
        '${numeros.substring(2, 6)}-'
        '${numeros.substring(6, 10)}';
  }

  return celular;
}
