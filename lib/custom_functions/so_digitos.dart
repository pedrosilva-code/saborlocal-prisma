

String soDigitos(String texto) {
  return texto.replaceAll(RegExp(r'[^0-9]'), '');
}
