

String? bin6(String? numero) {
  final n = (numero ?? '').replaceAll(RegExp(r'\D'), '');
  return n.length >= 6 ? n.substring(0, 6) : '';
}
