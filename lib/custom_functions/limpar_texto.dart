

String? limparTexto(String? texto) {
  return (texto ?? '').replaceAll(RegExp(r'\s+'), '');
}
