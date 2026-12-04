
import '/backend/schema/structs/index.dart';

dynamic itensParaApi(List<ItemCarrinhoStruct> itens) {
  return itens
      .map((i) => {'produto_id': i.produtoId, 'qtd': i.quantidade})
      .toList();
}
