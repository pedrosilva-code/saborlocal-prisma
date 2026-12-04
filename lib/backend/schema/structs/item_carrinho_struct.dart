// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ItemCarrinhoStruct extends BaseStruct {
  ItemCarrinhoStruct({
    String? nome,
    double? preco,
    String? urlImagem,
    String? observacao,
    int? quantidade,
    int? produtoId,
  })  : _nome = nome,
        _preco = preco,
        _urlImagem = urlImagem,
        _observacao = observacao,
        _quantidade = quantidade,
        _produtoId = produtoId;

  // "nome" field.
  String? _nome;
  String get nome => _nome ?? '';
  set nome(String? val) => _nome = val;

  bool hasNome() => _nome != null;

  // "preco" field.
  double? _preco;
  double get preco => _preco ?? 0.0;
  set preco(double? val) => _preco = val;

  void incrementPreco(double amount) => preco = preco + amount;

  bool hasPreco() => _preco != null;

  // "url_imagem" field.
  String? _urlImagem;
  String get urlImagem => _urlImagem ?? '';
  set urlImagem(String? val) => _urlImagem = val;

  bool hasUrlImagem() => _urlImagem != null;

  // "observacao" field.
  String? _observacao;
  String get observacao => _observacao ?? '';
  set observacao(String? val) => _observacao = val;

  bool hasObservacao() => _observacao != null;

  // "quantidade" field.
  int? _quantidade;
  int get quantidade => _quantidade ?? 0;
  set quantidade(int? val) => _quantidade = val;

  void incrementQuantidade(int amount) => quantidade = quantidade + amount;

  bool hasQuantidade() => _quantidade != null;

  // "produtoId" field.
  int? _produtoId;
  int get produtoId => _produtoId ?? 0;
  set produtoId(int? val) => _produtoId = val;

  void incrementProdutoId(int amount) => produtoId = produtoId + amount;

  bool hasProdutoId() => _produtoId != null;

  static ItemCarrinhoStruct fromMap(Map<String, dynamic> data) =>
      ItemCarrinhoStruct(
        nome: data['nome'] as String?,
        preco: castToType<double>(data['preco']),
        urlImagem: data['url_imagem'] as String?,
        observacao: data['observacao'] as String?,
        quantidade: castToType<int>(data['quantidade']),
        produtoId: castToType<int>(data['produtoId']),
      );

  static ItemCarrinhoStruct? maybeFromMap(dynamic data) => data is Map
      ? ItemCarrinhoStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'nome': _nome,
        'preco': _preco,
        'url_imagem': _urlImagem,
        'observacao': _observacao,
        'quantidade': _quantidade,
        'produtoId': _produtoId,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nome': serializeParam(
          _nome,
          ParamType.String,
        ),
        'preco': serializeParam(
          _preco,
          ParamType.double,
        ),
        'url_imagem': serializeParam(
          _urlImagem,
          ParamType.String,
        ),
        'observacao': serializeParam(
          _observacao,
          ParamType.String,
        ),
        'quantidade': serializeParam(
          _quantidade,
          ParamType.int,
        ),
        'produtoId': serializeParam(
          _produtoId,
          ParamType.int,
        ),
      }.withoutNulls;

  static ItemCarrinhoStruct fromSerializableMap(Map<String, dynamic> data) =>
      ItemCarrinhoStruct(
        nome: deserializeParam(
          data['nome'],
          ParamType.String,
          false,
        ),
        preco: deserializeParam(
          data['preco'],
          ParamType.double,
          false,
        ),
        urlImagem: deserializeParam(
          data['url_imagem'],
          ParamType.String,
          false,
        ),
        observacao: deserializeParam(
          data['observacao'],
          ParamType.String,
          false,
        ),
        quantidade: deserializeParam(
          data['quantidade'],
          ParamType.int,
          false,
        ),
        produtoId: deserializeParam(
          data['produtoId'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ItemCarrinhoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ItemCarrinhoStruct &&
        nome == other.nome &&
        preco == other.preco &&
        urlImagem == other.urlImagem &&
        observacao == other.observacao &&
        quantidade == other.quantidade &&
        produtoId == other.produtoId;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([nome, preco, urlImagem, observacao, quantidade, produtoId]);
}

ItemCarrinhoStruct createItemCarrinhoStruct({
  String? nome,
  double? preco,
  String? urlImagem,
  String? observacao,
  int? quantidade,
  int? produtoId,
}) =>
    ItemCarrinhoStruct(
      nome: nome,
      preco: preco,
      urlImagem: urlImagem,
      observacao: observacao,
      quantidade: quantidade,
      produtoId: produtoId,
    );
