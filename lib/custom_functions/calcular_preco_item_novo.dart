

double? calcularPrecoItemNovo(
  double? preco,
  int? quantidade,
) {
  if (preco == null || quantidade == null) {
    return 0.0;
  }

  // Realiza a multiplicação e divide por 100 para converter centavos em decimais
  double total = (preco * quantidade);
  return total;
}
