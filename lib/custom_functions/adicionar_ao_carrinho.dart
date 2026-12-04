
import '/backend/schema/structs/index.dart';

List<ItemCarrinhoStruct> adicionarAoCarrinho(
  List<ItemCarrinhoStruct> carrinho,
  int produtoId,
  String? nome,
  double? preco,
) {
  final lista = List<ItemCarrinhoStruct>.from(carrinho);
  final i =
      lista.indexWhere((e) => e.produtoId == produtoId && e.observacao.isEmpty);

  if (i >= 0) {
    lista[i] = ItemCarrinhoStruct(
      produtoId: lista[i].produtoId,
      nome: lista[i].nome,
      preco: lista[i].preco,
      quantidade: lista[i].quantidade + 1,
      observacao: lista[i].observacao,
    );
  } else {
    lista.add(ItemCarrinhoStruct(
      produtoId: produtoId,
      nome: nome,
      preco: preco,
      quantidade: 1,
      observacao: '',
    ));
  }
  return lista;
}
