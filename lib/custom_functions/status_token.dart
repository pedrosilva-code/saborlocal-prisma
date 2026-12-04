

String statusToken(String? token) {
  final t = token ?? '';
  return t.isEmpty ? 'token VAZIO' : 'token ok (${t.length} caracteres)';
}
