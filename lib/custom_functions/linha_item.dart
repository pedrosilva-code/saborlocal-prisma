

String? linhaItem(
  int? qtd,
  double? valorUnit,
) {
  final v = (valorUnit ?? 0).toStringAsFixed(2).replaceAll('.', ',');
  return '${qtd ?? 0}x · R\$ $v cada';
}
