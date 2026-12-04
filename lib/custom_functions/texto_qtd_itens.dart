
import '/backend/schema/structs/index.dart';

String textoQtdItens(List<ItemCarrinhoStruct>? carrinho) {
  final total =
      (carrinho ?? []).fold<int>(0, (soma, item) => soma + item.quantidade);
  return total == 1 ? '1 item' : '$total itens';
}
