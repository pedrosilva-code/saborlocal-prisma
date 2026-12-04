
import '/backend/schema/structs/index.dart';

double totalCarrinho(List<ItemCarrinhoStruct>? carrinho) {
  return (carrinho ?? [])
      .fold<double>(0, (soma, item) => soma + item.preco * item.quantidade);
}
