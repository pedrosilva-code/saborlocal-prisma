

String? formatacaoValor(dynamic valor) {
  if (valor == null) {
    return null;
  }
  double precoReal = valor;
  return "R\$ " + precoReal.toStringAsFixed(2).replaceAll('.', ',');
}
