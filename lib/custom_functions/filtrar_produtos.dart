

List<dynamic>? filtrarProdutos(
  List<dynamic>? lista,
  String? texto,
) {
  final t = (texto ?? '').trim().toLowerCase();
  final base = lista ?? [];
  if (t.isEmpty) return base;
  return base
      .where((p) => (p['nome'] ?? '').toString().toLowerCase().contains(t))
      .toList();
}
