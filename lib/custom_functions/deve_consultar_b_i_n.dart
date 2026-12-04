

bool deveConsultarBIN(
  String? numero,
  String? ultimoBIN,
) {
  final n = (numero ?? '').replaceAll(RegExp(r'\D'), '');
  if (n.length < 6) return false;
  return n.substring(0, 6) != (ultimoBIN ?? '');
}
