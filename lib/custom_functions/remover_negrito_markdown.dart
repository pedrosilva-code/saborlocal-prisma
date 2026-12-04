

String? removerNegritoMarkdown(String texto) {
  return texto.replaceAll('**', '').replaceAll('//', '').replaceAll('"', '');
}
