import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _authToken = prefs.getString('ff_authToken') ?? _authToken;
    });
    _safeInit(() {
      _itemCarrinho = prefs
              .getStringList('ff_itemCarrinho')
              ?.map((x) {
                try {
                  return ItemCarrinhoStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _itemCarrinho;
    });
    _safeInit(() {
      _nomeUsuario = prefs.getString('ff_nomeUsuario') ?? _nomeUsuario;
    });
    _safeInit(() {
      _emailUsuario = prefs.getString('ff_emailUsuario') ?? _emailUsuario;
    });
    _safeInit(() {
      _celularUsuario = prefs.getString('ff_celularUsuario') ?? _celularUsuario;
    });
    _safeInit(() {
      _cpfUsuario = prefs.getString('ff_cpfUsuario') ?? _cpfUsuario;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _authToken = '';
  String get authToken => _authToken;
  set authToken(String value) {
    _authToken = value;
    prefs.setString('ff_authToken', value);
  }

  String _emailCadastro = '';
  String get emailCadastro => _emailCadastro;
  set emailCadastro(String value) {
    _emailCadastro = value;
  }

  List<ItemCarrinhoStruct> _carrinho = [];
  List<ItemCarrinhoStruct> get carrinho => _carrinho;
  set carrinho(List<ItemCarrinhoStruct> value) {
    _carrinho = value;
  }

  void addToCarrinho(ItemCarrinhoStruct value) {
    carrinho.add(value);
  }

  void removeFromCarrinho(ItemCarrinhoStruct value) {
    carrinho.remove(value);
  }

  void removeAtIndexFromCarrinho(int index) {
    carrinho.removeAt(index);
  }

  void updateCarrinhoAtIndex(
    int index,
    ItemCarrinhoStruct Function(ItemCarrinhoStruct) updateFn,
  ) {
    carrinho[index] = updateFn(_carrinho[index]);
  }

  void insertAtIndexInCarrinho(int index, ItemCarrinhoStruct value) {
    carrinho.insert(index, value);
  }

  List<dynamic> _produtosBusca = [];
  List<dynamic> get produtosBusca => _produtosBusca;
  set produtosBusca(List<dynamic> value) {
    _produtosBusca = value;
  }

  void addToProdutosBusca(dynamic value) {
    produtosBusca.add(value);
  }

  void removeFromProdutosBusca(dynamic value) {
    produtosBusca.remove(value);
  }

  void removeAtIndexFromProdutosBusca(int index) {
    produtosBusca.removeAt(index);
  }

  void updateProdutosBuscaAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    produtosBusca[index] = updateFn(_produtosBusca[index]);
  }

  void insertAtIndexInProdutosBusca(int index, dynamic value) {
    produtosBusca.insert(index, value);
  }

  String _categoriaSelecionada = '';
  String get categoriaSelecionada => _categoriaSelecionada;
  set categoriaSelecionada(String value) {
    _categoriaSelecionada = value;
  }

  List<DtCartaoStruct> _listaCartoes = [];
  List<DtCartaoStruct> get listaCartoes => _listaCartoes;
  set listaCartoes(List<DtCartaoStruct> value) {
    _listaCartoes = value;
  }

  void addToListaCartoes(DtCartaoStruct value) {
    listaCartoes.add(value);
  }

  void removeFromListaCartoes(DtCartaoStruct value) {
    listaCartoes.remove(value);
  }

  void removeAtIndexFromListaCartoes(int index) {
    listaCartoes.removeAt(index);
  }

  void updateListaCartoesAtIndex(
    int index,
    DtCartaoStruct Function(DtCartaoStruct) updateFn,
  ) {
    listaCartoes[index] = updateFn(_listaCartoes[index]);
  }

  void insertAtIndexInListaCartoes(int index, DtCartaoStruct value) {
    listaCartoes.insert(index, value);
  }

  bool _adicionandoCartao = false;
  bool get adicionandoCartao => _adicionandoCartao;
  set adicionandoCartao(bool value) {
    _adicionandoCartao = value;
  }

  bool _temCartao = false;
  bool get temCartao => _temCartao;
  set temCartao(bool value) {
    _temCartao = value;
  }

  int _cartaoSelecionadoIndex = 0;
  int get cartaoSelecionadoIndex => _cartaoSelecionadoIndex;
  set cartaoSelecionadoIndex(int value) {
    _cartaoSelecionadoIndex = value;
  }

  bool _editandoCartao = false;
  bool get editandoCartao => _editandoCartao;
  set editandoCartao(bool value) {
    _editandoCartao = value;
  }

  String _bandeiraCartao = '';
  String get bandeiraCartao => _bandeiraCartao;
  set bandeiraCartao(String value) {
    _bandeiraCartao = value;
  }

  String _bancoCartao = '';
  String get bancoCartao => _bancoCartao;
  set bancoCartao(String value) {
    _bancoCartao = value;
  }

  List<ItemCarrinhoStruct> _historicoPedidos = [];
  List<ItemCarrinhoStruct> get historicoPedidos => _historicoPedidos;
  set historicoPedidos(List<ItemCarrinhoStruct> value) {
    _historicoPedidos = value;
  }

  void addToHistoricoPedidos(ItemCarrinhoStruct value) {
    historicoPedidos.add(value);
  }

  void removeFromHistoricoPedidos(ItemCarrinhoStruct value) {
    historicoPedidos.remove(value);
  }

  void removeAtIndexFromHistoricoPedidos(int index) {
    historicoPedidos.removeAt(index);
  }

  void updateHistoricoPedidosAtIndex(
    int index,
    ItemCarrinhoStruct Function(ItemCarrinhoStruct) updateFn,
  ) {
    historicoPedidos[index] = updateFn(_historicoPedidos[index]);
  }

  void insertAtIndexInHistoricoPedidos(int index, ItemCarrinhoStruct value) {
    historicoPedidos.insert(index, value);
  }

  int _clienteId = 0;
  int get clienteId => _clienteId;
  set clienteId(int value) {
    _clienteId = value;
  }

  List<ItemCarrinhoStruct> _itemCarrinho = [];
  List<ItemCarrinhoStruct> get itemCarrinho => _itemCarrinho;
  set itemCarrinho(List<ItemCarrinhoStruct> value) {
    _itemCarrinho = value;
    prefs.setStringList(
        'ff_itemCarrinho', value.map((x) => x.serialize()).toList());
  }

  void addToItemCarrinho(ItemCarrinhoStruct value) {
    itemCarrinho.add(value);
    prefs.setStringList(
        'ff_itemCarrinho', _itemCarrinho.map((x) => x.serialize()).toList());
  }

  void removeFromItemCarrinho(ItemCarrinhoStruct value) {
    itemCarrinho.remove(value);
    prefs.setStringList(
        'ff_itemCarrinho', _itemCarrinho.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromItemCarrinho(int index) {
    itemCarrinho.removeAt(index);
    prefs.setStringList(
        'ff_itemCarrinho', _itemCarrinho.map((x) => x.serialize()).toList());
  }

  void updateItemCarrinhoAtIndex(
    int index,
    ItemCarrinhoStruct Function(ItemCarrinhoStruct) updateFn,
  ) {
    itemCarrinho[index] = updateFn(_itemCarrinho[index]);
    prefs.setStringList(
        'ff_itemCarrinho', _itemCarrinho.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInItemCarrinho(int index, ItemCarrinhoStruct value) {
    itemCarrinho.insert(index, value);
    prefs.setStringList(
        'ff_itemCarrinho', _itemCarrinho.map((x) => x.serialize()).toList());
  }

  String _termoPesquisa = '';
  String get termoPesquisa => _termoPesquisa;
  set termoPesquisa(String value) {
    _termoPesquisa = value;
  }

  int _pedidoAtualId = 0;
  int get pedidoAtualId => _pedidoAtualId;
  set pedidoAtualId(int value) {
    _pedidoAtualId = value;
  }

  String _nomeUsuario = '';
  String get nomeUsuario => _nomeUsuario;
  set nomeUsuario(String value) {
    _nomeUsuario = value;
    prefs.setString('ff_nomeUsuario', value);
  }

  String _emailUsuario = '';
  String get emailUsuario => _emailUsuario;
  set emailUsuario(String value) {
    _emailUsuario = value;
    prefs.setString('ff_emailUsuario', value);
  }

  String _celularUsuario = '';
  String get celularUsuario => _celularUsuario;
  set celularUsuario(String value) {
    _celularUsuario = value;
    prefs.setString('ff_celularUsuario', value);
  }

  String _cpfUsuario = '';
  String get cpfUsuario => _cpfUsuario;
  set cpfUsuario(String value) {
    _cpfUsuario = value;
    prefs.setString('ff_cpfUsuario', value);
  }

  List<MensagemChatStruct> _MensagensChat = [];
  List<MensagemChatStruct> get MensagensChat => _MensagensChat;
  set MensagensChat(List<MensagemChatStruct> value) {
    _MensagensChat = value;
  }

  void addToMensagensChat(MensagemChatStruct value) {
    MensagensChat.add(value);
  }

  void removeFromMensagensChat(MensagemChatStruct value) {
    MensagensChat.remove(value);
  }

  void removeAtIndexFromMensagensChat(int index) {
    MensagensChat.removeAt(index);
  }

  void updateMensagensChatAtIndex(
    int index,
    MensagemChatStruct Function(MensagemChatStruct) updateFn,
  ) {
    MensagensChat[index] = updateFn(_MensagensChat[index]);
  }

  void insertAtIndexInMensagensChat(int index, MensagemChatStruct value) {
    MensagensChat.insert(index, value);
  }

  int _enderecoEditandoId = 0;
  int get enderecoEditandoId => _enderecoEditandoId;
  set enderecoEditandoId(int value) {
    _enderecoEditandoId = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
