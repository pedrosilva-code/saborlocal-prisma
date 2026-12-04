// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DtCartaoStruct extends BaseStruct {
  DtCartaoStruct({
    String? nomeTitular,
    String? numeroCartao,
    String? validade,
    String? cvv,
    String? banco,
    String? bandeira,
    int? cartaoId,
    String? finalCartao,
  })  : _nomeTitular = nomeTitular,
        _numeroCartao = numeroCartao,
        _validade = validade,
        _cvv = cvv,
        _banco = banco,
        _bandeira = bandeira,
        _cartaoId = cartaoId,
        _finalCartao = finalCartao;

  // "nomeTitular" field.
  String? _nomeTitular;
  String get nomeTitular => _nomeTitular ?? '';
  set nomeTitular(String? val) => _nomeTitular = val;

  bool hasNomeTitular() => _nomeTitular != null;

  // "numeroCartao" field.
  String? _numeroCartao;
  String get numeroCartao => _numeroCartao ?? '';
  set numeroCartao(String? val) => _numeroCartao = val;

  bool hasNumeroCartao() => _numeroCartao != null;

  // "validade" field.
  String? _validade;
  String get validade => _validade ?? '';
  set validade(String? val) => _validade = val;

  bool hasValidade() => _validade != null;

  // "cvv" field.
  String? _cvv;
  String get cvv => _cvv ?? '';
  set cvv(String? val) => _cvv = val;

  bool hasCvv() => _cvv != null;

  // "banco" field.
  String? _banco;
  String get banco => _banco ?? '';
  set banco(String? val) => _banco = val;

  bool hasBanco() => _banco != null;

  // "bandeira" field.
  String? _bandeira;
  String get bandeira => _bandeira ?? '';
  set bandeira(String? val) => _bandeira = val;

  bool hasBandeira() => _bandeira != null;

  // "cartaoId" field.
  int? _cartaoId;
  int get cartaoId => _cartaoId ?? 0;
  set cartaoId(int? val) => _cartaoId = val;

  void incrementCartaoId(int amount) => cartaoId = cartaoId + amount;

  bool hasCartaoId() => _cartaoId != null;

  // "finalCartao" field.
  String? _finalCartao;
  String get finalCartao => _finalCartao ?? '';
  set finalCartao(String? val) => _finalCartao = val;

  bool hasFinalCartao() => _finalCartao != null;

  static DtCartaoStruct fromMap(Map<String, dynamic> data) => DtCartaoStruct(
        nomeTitular: data['nomeTitular'] as String?,
        numeroCartao: data['numeroCartao'] as String?,
        validade: data['validade'] as String?,
        cvv: data['cvv'] as String?,
        banco: data['banco'] as String?,
        bandeira: data['bandeira'] as String?,
        cartaoId: castToType<int>(data['cartaoId']),
        finalCartao: data['finalCartao'] as String?,
      );

  static DtCartaoStruct? maybeFromMap(dynamic data) =>
      data is Map ? DtCartaoStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'nomeTitular': _nomeTitular,
        'numeroCartao': _numeroCartao,
        'validade': _validade,
        'cvv': _cvv,
        'banco': _banco,
        'bandeira': _bandeira,
        'cartaoId': _cartaoId,
        'finalCartao': _finalCartao,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'nomeTitular': serializeParam(
          _nomeTitular,
          ParamType.String,
        ),
        'numeroCartao': serializeParam(
          _numeroCartao,
          ParamType.String,
        ),
        'validade': serializeParam(
          _validade,
          ParamType.String,
        ),
        'cvv': serializeParam(
          _cvv,
          ParamType.String,
        ),
        'banco': serializeParam(
          _banco,
          ParamType.String,
        ),
        'bandeira': serializeParam(
          _bandeira,
          ParamType.String,
        ),
        'cartaoId': serializeParam(
          _cartaoId,
          ParamType.int,
        ),
        'finalCartao': serializeParam(
          _finalCartao,
          ParamType.String,
        ),
      }.withoutNulls;

  static DtCartaoStruct fromSerializableMap(Map<String, dynamic> data) =>
      DtCartaoStruct(
        nomeTitular: deserializeParam(
          data['nomeTitular'],
          ParamType.String,
          false,
        ),
        numeroCartao: deserializeParam(
          data['numeroCartao'],
          ParamType.String,
          false,
        ),
        validade: deserializeParam(
          data['validade'],
          ParamType.String,
          false,
        ),
        cvv: deserializeParam(
          data['cvv'],
          ParamType.String,
          false,
        ),
        banco: deserializeParam(
          data['banco'],
          ParamType.String,
          false,
        ),
        bandeira: deserializeParam(
          data['bandeira'],
          ParamType.String,
          false,
        ),
        cartaoId: deserializeParam(
          data['cartaoId'],
          ParamType.int,
          false,
        ),
        finalCartao: deserializeParam(
          data['finalCartao'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DtCartaoStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DtCartaoStruct &&
        nomeTitular == other.nomeTitular &&
        numeroCartao == other.numeroCartao &&
        validade == other.validade &&
        cvv == other.cvv &&
        banco == other.banco &&
        bandeira == other.bandeira &&
        cartaoId == other.cartaoId &&
        finalCartao == other.finalCartao;
  }

  @override
  int get hashCode => const ListEquality().hash([
        nomeTitular,
        numeroCartao,
        validade,
        cvv,
        banco,
        bandeira,
        cartaoId,
        finalCartao
      ]);
}

DtCartaoStruct createDtCartaoStruct({
  String? nomeTitular,
  String? numeroCartao,
  String? validade,
  String? cvv,
  String? banco,
  String? bandeira,
  int? cartaoId,
  String? finalCartao,
}) =>
    DtCartaoStruct(
      nomeTitular: nomeTitular,
      numeroCartao: numeroCartao,
      validade: validade,
      cvv: cvv,
      banco: banco,
      bandeira: bandeira,
      cartaoId: cartaoId,
      finalCartao: finalCartao,
    );
