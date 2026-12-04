

bool filtrarPedido(
  int? pedidoId,
  String? status,
  String? busca,
) {
  if (busca == null || busca.trim().isEmpty) return true;
  final termo = busca.trim().toLowerCase();
  final matchId =
      pedidoId != null && pedidoId.toString().toLowerCase().contains(termo);
  final matchStatus = status != null && status.toLowerCase().contains(termo);
  return matchId || matchStatus;
}
