import 'dart:convert';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start APIs personalizadas Group Code

class APIsPersonalizadasGroup {
  static String getBaseUrl() =>
      'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm';
  static Map<String, String> headers = {};
  static CadastroClienteCall cadastroClienteCall = CadastroClienteCall();
  static ValidarCodigoCall validarCodigoCall = ValidarCodigoCall();
  static CadastrarEnderecoCall cadastrarEnderecoCall = CadastrarEnderecoCall();
  static ListarPedidoCall listarPedidoCall = ListarPedidoCall();
}

class CadastroClienteCall {
  Future<ApiCallResponse> call({
    String? nome = '',
    String? senha = '',
    String? email = '',
    String? cpf = '',
    String? celular = '',
  }) async {
    final baseUrl = APIsPersonalizadasGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "nome": ${nome == null ? 'null' : '"${escapeStringForJson(nome)}"'},
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "senha": ${senha == null ? 'null' : '"${escapeStringForJson(senha)}"'},
  "cpf": ${cpf == null ? 'null' : '"${escapeStringForJson(cpf)}"'},
  "celular": ${celular == null ? 'null' : '"${escapeStringForJson(celular)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'cadastroCliente',
      apiUrl: '${baseUrl}/cadastroCliente',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ValidarCodigoCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? codigo = '',
  }) async {
    final baseUrl = APIsPersonalizadasGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "codigo": ${codigo == null ? 'null' : '"${escapeStringForJson(codigo)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'validarCodigo',
      apiUrl: '${baseUrl}/validarCodigo',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic authToken(dynamic response) => getJsonField(
        response,
        r'''$.authToken''',
      );
  String? mensagemErro(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class CadastrarEnderecoCall {
  Future<ApiCallResponse> call({
    String? cep = '',
    String? logradouro = '',
    String? numero = '',
    String? bairro = '',
    String? complemento = '',
    String? referencia = '',
    String? token = '',
  }) async {
    final baseUrl = APIsPersonalizadasGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "cep": ${cep == null ? 'null' : '"${escapeStringForJson(cep)}"'},
  "logradouro": ${logradouro == null ? 'null' : '"${escapeStringForJson(logradouro)}"'},
  "numero": ${numero == null ? 'null' : '"${escapeStringForJson(numero)}"'},
  "bairro": ${bairro == null ? 'null' : '"${escapeStringForJson(bairro)}"'},
  "complemento": ${complemento == null ? 'null' : '"${escapeStringForJson(complemento)}"'},
  "referencia": ${referencia == null ? 'null' : '"${escapeStringForJson(referencia)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'cadastrarEndereco',
      apiUrl: '${baseUrl}/cadastrarEndereco',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  dynamic mensagemErro(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
  int? enderecoId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.endereco_id''',
      ));
}

class ListarPedidoCall {
  Future<ApiCallResponse> call({
    String? authToken = '',
    int? pedidoId,
  }) async {
    final baseUrl = APIsPersonalizadasGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'listarPedido',
      apiUrl: '${baseUrl}/listarPedido',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'authtoken': authToken,
        'pedido_id': pedidoId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  double? total(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.total''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  List? itens(dynamic response) => getJsonField(
        response,
        r'''$.itens''',
        true,
      ) as List?;
  List<int>? qtdItens(dynamic response) => (getJsonField(
        response,
        r'''$.itens[:].qtd''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
}

/// End APIs personalizadas Group Code

class ViaCEPCall {
  static Future<ApiCallResponse> call({
    String? cep = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ViaCEP',
      apiUrl: 'https://viacep.com.br/ws/${cep}/json/',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? rua(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.logradouro''',
      ));
  static String? bairro(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.bairro''',
      ));
  static String? complemento(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.complemento''',
      ));
}

class MenuProdutosCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'MenuProdutos',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:OxTIgjk1/produto',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class LoginUserCall {
  static Future<ApiCallResponse> call({
    String? email = '',
    String? password = '',
  }) async {
    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'LoginUser',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:gqeYSCQU/auth/login',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? authToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.authToken''',
      ));
  static int? clienteId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.dad.id''',
      ));
}

class ApiBuscarProdutosCall {
  static Future<ApiCallResponse> call({
    String? busca = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ApiBuscarProdutos',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/buscarProdutos',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'busca': busca,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$.produtos[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? nome(dynamic response) => (getJsonField(
        response,
        r'''$.produtos[:].nome''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? descricao(dynamic response) => (getJsonField(
        response,
        r'''$.produtos[:].descricao''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<int>? preco(dynamic response) => (getJsonField(
        response,
        r'''$.produtos[:].preco''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? categoria(dynamic response) => (getJsonField(
        response,
        r'''$.produtos[:].categoria''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? imagemURL(dynamic response) => (getJsonField(
        response,
        r'''$.produtos[:].imagem.url''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List? produtos(dynamic response) => getJsonField(
        response,
        r'''$.produtos''',
        true,
      ) as List?;
}

class ApiProdutosCategoriaCall {
  static Future<ApiCallResponse> call({
    String? categoria = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ApiProdutosCategoria',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/produtosCategoria',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'categoria': "${categoria}",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? produtos(dynamic response) => getJsonField(
        response,
        r'''$.produtos''',
        true,
      ) as List?;
}

class ConsultarBINCall {
  static Future<ApiCallResponse> call({
    String? bin = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ConsultarBIN',
      apiUrl: 'https://lookup.binlist.net/${bin}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? bandeira(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.scheme''',
      ));
  static String? nomedobanco(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.bank.name''',
      ));
}

class ApiHistoricoPedidosCall {
  static Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ApiHistoricoPedidos',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/historicoPedidos',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<int>? pedidoId(dynamic response) => (getJsonField(
        response,
        r'''$[:].pedido_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<int>? data(dynamic response) => (getJsonField(
        response,
        r'''$[:].data''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? status(dynamic response) => (getJsonField(
        response,
        r'''$[:].status''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<double>? total(dynamic response) => (getJsonField(
        response,
        r'''$[:].total''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<double>(x))
          .withoutNulls
          .toList();
  static List? pedidos(dynamic response) => getJsonField(
        response,
        r'''$.*''',
        true,
      ) as List?;
}

class ListarCartoesCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'listarCartoes',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/listarCartoes',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? cartaoId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[0].cartao_id''',
      ));
  static String? finalcartao(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[0].final_cartao''',
      ));
  static String? bandeira(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[0].bandeira''',
      ));
  static String? titular(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[0].titular''',
      ));
  static String? validade(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[0].validade''',
      ));
  static List<int>? lista(dynamic response) => (getJsonField(
        response,
        r'''$[:].cartao_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static String? banco(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[0].banco''',
      ));
}

class CadastrarCartaoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    String? numero = '',
    String? titular = '',
    String? validade = '',
    String? cvv = '',
    String? bandeira = '',
    String? banco = '',
  }) async {
    final ffApiRequestBody = '''
{
  "numero": "${numero}",
  "titular": "${titular}",
  "validade": "${validade}",
  "cvv": "${cvv}",
  "bandeira": "${bandeira}",
  "banco": "${banco}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'cadastrarCartao',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/cadastrarCartao',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.TEXT,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? cartaoID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.cartao_id''',
      ));
  static String? mensagem(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class ExcluirCartaoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    int? cartaoId,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'excluirCartao',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/excluirCartao',
      callType: ApiCallType.DELETE,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {
        'cartao_id': "${cartaoId}",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic mensagem(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class PagarPedidoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    String? pedidoId = '',
    int? cartaoId,
  }) async {
    final ffApiRequestBody = '''
{
  "pedido_id": ${pedidoId},
  "cartao_id": ${cartaoId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'pagarPedido',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/pagarPedido',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.TEXT,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic statusPagamento(dynamic response) => getJsonField(
        response,
        r'''$.status_pagamento''',
      );
  static dynamic idPayment(dynamic response) => getJsonField(
        response,
        r'''$.idpayment''',
      );
  static dynamic mensagem(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class ChatBotCall {
  static Future<ApiCallResponse> call({
    String? mensagem = '',
    String? authToken = '',
  }) async {
    final ffApiRequestBody = '''
{
  "mensagem": ${mensagem == null ? 'null' : '"${escapeStringForJson(mensagem)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ChatBot',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/chat/Mensagem',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? resposta(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.resposta''',
      ));
}

class CriarPedidoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    dynamic itensJson,
  }) async {
    final itens = _serializeJson(itensJson);
    final ffApiRequestBody = '''
{ "itens": ${itens} 
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'criarPedido',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/criarPedido',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.TEXT,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? pedidoId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.pedido_id''',
      ));
  static double? total(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.total''',
      ));
  static dynamic mensagem(dynamic response) => getJsonField(
        response,
        r'''$.message''',
      );
}

class EnderecoExcluirCall {
  static Future<ApiCallResponse> call({
    int? id,
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'enderecoExcluir',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/enderecoExcluir/${id}',
      callType: ApiCallType.DELETE,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SalvaEnderecoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    String? cep = '',
    String? logradouro = '',
    String? numero = '',
    String? bairro = '',
    String? complemento = '',
    String? referencia = '',
  }) async {
    final ffApiRequestBody = '''
{
  "cep": ${cep == null ? 'null' : '"${escapeStringForJson(cep)}"'},
  "logradouro": ${logradouro == null ? 'null' : '"${escapeStringForJson(logradouro)}"'},
  "numero": ${numero == null ? 'null' : '"${escapeStringForJson(numero)}"'},
  "bairro": ${bairro == null ? 'null' : '"${escapeStringForJson(bairro)}"'},
  "complemento": ${complemento == null ? 'null' : '"${escapeStringForJson(complemento)}"'},
  "referencia": ${referencia == null ? 'null' : '"${escapeStringForJson(referencia)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'salvaEndereco',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/salvaEndereco',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ReenviarCodigoCall {
  static Future<ApiCallResponse> call({
    String? email = '',
  }) async {
    final ffApiRequestBody = '''
{ "email": "${email}" }''';
    return ApiManager.instance.makeApiCall(
      callName: 'reenviarCodigo',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/reenviarCodigo',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.TEXT,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic mensagem(dynamic response) => getJsonField(
        response,
        r'''$.mensagem''',
      );
}

class AtualizaEnderecoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    int? enderecoId,
    String? cep = '',
    String? logradouro = '',
    String? numero = '',
    String? bairro = '',
    String? complemento = '',
    String? referencia = '',
  }) async {
    final ffApiRequestBody = '''
{
  "endereco_id": ${enderecoId},
  "cep": ${cep == null ? 'null' : '"${escapeStringForJson(cep)}"'},
  "logradouro": ${logradouro == null ? 'null' : '"${escapeStringForJson(logradouro)}"'},
  "numero": ${numero == null ? 'null' : '"${escapeStringForJson(numero)}"'},
  "bairro": ${bairro == null ? 'null' : '"${escapeStringForJson(bairro)}"'},
  "complemento": ${complemento == null ? 'null' : '"${escapeStringForJson(complemento)}"'},
  "referencia": ${referencia == null ? 'null' : '"${escapeStringForJson(referencia)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'atualizaEndereco',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/atualizaEndereco',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class MarcarEnderecoPadraoCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
    int? id,
  }) async {
    final ffApiRequestBody = '''
{
  "endereco_id": ${id}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'marcarEnderecoPadrao',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/marcarEnderecoPadrao',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ConsultaEnderecoDoClienteCall {
  static Future<ApiCallResponse> call({
    String? authToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'consultaEnderecoDoCliente',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/consultaEnderecoDoCliente',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${authToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? listaEnderecos(dynamic response) => getJsonField(
        response,
        r'''$[:]''',
        true,
      ) as List?;
}

class PerguntasFAQCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'perguntasFAQ',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:LwfnG2Vm/perguntasFaq',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? perguntas(dynamic response) => getJsonField(
        response,
        r'''$.perguntas''',
        true,
      ) as List?;
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}
