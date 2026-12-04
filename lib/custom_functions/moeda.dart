

String? moeda(double? valor) {
  final parsed =
      double.tryParse(valor?.toString().replaceAll(',', '.') ?? '') ?? 0.0;
  final v = parsed.toStringAsFixed(2).replaceAll('.', ',');
  return 'R\$ $v';
}
