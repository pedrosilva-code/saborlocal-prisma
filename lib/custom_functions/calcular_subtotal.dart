
import '/backend/schema/structs/index.dart';

double? calcularSubtotal(List<ItemCarrinhoStruct>? itens) {
  if (itens == null || itens.isEmpty) {
    return 0.0;
  }

  double total = 0.0;
  for (var item in itens) {
    total += (item.preco ?? 0.0) * (item.quantidade ?? 0);
  }
  return total;
}
