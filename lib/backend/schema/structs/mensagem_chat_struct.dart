// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MensagemChatStruct extends BaseStruct {
  MensagemChatStruct({
    String? autor,
    String? texto,
    String? hora,
    bool? erro,
  })  : _autor = autor,
        _texto = texto,
        _hora = hora,
        _erro = erro;

  // "autor" field.
  String? _autor;
  String get autor => _autor ?? '';
  set autor(String? val) => _autor = val;

  bool hasAutor() => _autor != null;

  // "texto" field.
  String? _texto;
  String get texto => _texto ?? '';
  set texto(String? val) => _texto = val;

  bool hasTexto() => _texto != null;

  // "hora" field.
  String? _hora;
  String get hora => _hora ?? '';
  set hora(String? val) => _hora = val;

  bool hasHora() => _hora != null;

  // "erro" field.
  bool? _erro;
  bool get erro => _erro ?? false;
  set erro(bool? val) => _erro = val;

  bool hasErro() => _erro != null;

  static MensagemChatStruct fromMap(Map<String, dynamic> data) =>
      MensagemChatStruct(
        autor: data['autor'] as String?,
        texto: data['texto'] as String?,
        hora: data['hora'] as String?,
        erro: data['erro'] as bool?,
      );

  static MensagemChatStruct? maybeFromMap(dynamic data) => data is Map
      ? MensagemChatStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'autor': _autor,
        'texto': _texto,
        'hora': _hora,
        'erro': _erro,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'autor': serializeParam(
          _autor,
          ParamType.String,
        ),
        'texto': serializeParam(
          _texto,
          ParamType.String,
        ),
        'hora': serializeParam(
          _hora,
          ParamType.String,
        ),
        'erro': serializeParam(
          _erro,
          ParamType.bool,
        ),
      }.withoutNulls;

  static MensagemChatStruct fromSerializableMap(Map<String, dynamic> data) =>
      MensagemChatStruct(
        autor: deserializeParam(
          data['autor'],
          ParamType.String,
          false,
        ),
        texto: deserializeParam(
          data['texto'],
          ParamType.String,
          false,
        ),
        hora: deserializeParam(
          data['hora'],
          ParamType.String,
          false,
        ),
        erro: deserializeParam(
          data['erro'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'MensagemChatStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is MensagemChatStruct &&
        autor == other.autor &&
        texto == other.texto &&
        hora == other.hora &&
        erro == other.erro;
  }

  @override
  int get hashCode => const ListEquality().hash([autor, texto, hora, erro]);
}

MensagemChatStruct createMensagemChatStruct({
  String? autor,
  String? texto,
  String? hora,
  bool? erro,
}) =>
    MensagemChatStruct(
      autor: autor,
      texto: texto,
      hora: hora,
      erro: erro,
    );
