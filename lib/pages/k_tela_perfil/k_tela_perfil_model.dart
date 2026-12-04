import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'k_tela_perfil_widget.dart' show KTelaPerfilWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class KTelaPerfilModel extends FlutterFlowModel<KTelaPerfilWidget> {
  ///  Local state fields for this page.

  String? secaoPerfil = 'menu';

  String? ultimoBIN;

  ///  State fields for stateful widgets in this page.

  final formKey2 = GlobalKey<FormState>();
  final formKey3 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // Stores action output result for [Backend Call - API (excluirCartao)] action in Button widget.
  ApiCallResponse? excluirCartao;
  Completer<ApiCallResponse>? apiRequestCompleter1;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // Stores action output result for [Backend Call - API (ConsultarBIN)] action in TextField widget.
  ApiCallResponse? apiResult78u;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode5;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  // Stores action output result for [Backend Call - API (marcarEnderecoPadrao)] action in IconButton widget.
  ApiCallResponse? apiMarcEndPadrao;
  Completer<ApiCallResponse>? apiRequestCompleter2;
  // Stores action output result for [Backend Call - API (enderecoExcluir)] action in IconButton widget.
  ApiCallResponse? excluirEnderecoResp;
  // State field(s) for TextFieldCEPadd widget.
  FocusNode? textFieldCEPaddFocusNode;
  TextEditingController? textFieldCEPaddTextController;
  late MaskTextInputFormatter textFieldCEPaddMask;
  String? Function(BuildContext, String?)?
      textFieldCEPaddTextControllerValidator;
  String? _textFieldCEPaddTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo Obrigatório.';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 10) {
      return 'Este campo apenas aceita 10 caracteres.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (ViaCEP)] action in TextFieldCEPadd widget.
  ApiCallResponse? apiResult7n7;
  // State field(s) for TextFieldLogradouroadd widget.
  FocusNode? textFieldLogradouroaddFocusNode;
  TextEditingController? textFieldLogradouroaddTextController;
  String? Function(BuildContext, String?)?
      textFieldLogradouroaddTextControllerValidator;
  String? _textFieldLogradouroaddTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo obrigatório';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }

    return null;
  }

  // State field(s) for TextFieldNumeroadd widget.
  FocusNode? textFieldNumeroaddFocusNode;
  TextEditingController? textFieldNumeroaddTextController;
  String? Function(BuildContext, String?)?
      textFieldNumeroaddTextControllerValidator;
  String? _textFieldNumeroaddTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo Obrigatório';
    }

    if (val.length < 1) {
      return 'Caso não tenha numero coloque S/N';
    }

    return null;
  }

  // State field(s) for TextFieldBairroadd widget.
  FocusNode? textFieldBairroaddFocusNode;
  TextEditingController? textFieldBairroaddTextController;
  String? Function(BuildContext, String?)?
      textFieldBairroaddTextControllerValidator;
  String? _textFieldBairroaddTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo Obrigatório!';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }

    return null;
  }

  // State field(s) for TextFieldComplementoadd widget.
  FocusNode? textFieldComplementoaddFocusNode;
  TextEditingController? textFieldComplementoaddTextController;
  String? Function(BuildContext, String?)?
      textFieldComplementoaddTextControllerValidator;
  // State field(s) for TextFieldReferenciaadd widget.
  FocusNode? textFieldReferenciaaddFocusNode;
  TextEditingController? textFieldReferenciaaddTextController;
  String? Function(BuildContext, String?)?
      textFieldReferenciaaddTextControllerValidator;
  // Stores action output result for [Backend Call - API (salvaEndereco)] action in Button widget.
  ApiCallResponse? salvaEnderecoResp;
  // State field(s) for TextFieldAltCEP widget.
  FocusNode? textFieldAltCEPFocusNode;
  TextEditingController? textFieldAltCEPTextController;
  late MaskTextInputFormatter textFieldAltCEPMask;
  String? Function(BuildContext, String?)?
      textFieldAltCEPTextControllerValidator;
  String? _textFieldAltCEPTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo Obrigatório.';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }
    if (val.length > 10) {
      return 'Este campo apenas aceita 10 caracteres.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (ViaCEP)] action in TextFieldAltCEP widget.
  ApiCallResponse? apiResult7n74;
  // State field(s) for TextFieldAltLogradouro widget.
  FocusNode? textFieldAltLogradouroFocusNode;
  TextEditingController? textFieldAltLogradouroTextController;
  String? Function(BuildContext, String?)?
      textFieldAltLogradouroTextControllerValidator;
  String? _textFieldAltLogradouroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo obrigatório';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }

    return null;
  }

  // State field(s) for TextFieldAltNumero widget.
  FocusNode? textFieldAltNumeroFocusNode;
  TextEditingController? textFieldAltNumeroTextController;
  String? Function(BuildContext, String?)?
      textFieldAltNumeroTextControllerValidator;
  String? _textFieldAltNumeroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo Obrigatório';
    }

    if (val.length < 1) {
      return 'Caso não tenha numero coloque S/N';
    }

    return null;
  }

  // State field(s) for TextFieldAltBairro widget.
  FocusNode? textFieldAltBairroFocusNode;
  TextEditingController? textFieldAltBairroTextController;
  String? Function(BuildContext, String?)?
      textFieldAltBairroTextControllerValidator;
  String? _textFieldAltBairroTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Campo Obrigatório!';
    }

    if (val.length < 1) {
      return 'Requires at least 1 characters.';
    }

    return null;
  }

  // State field(s) for TextFieldAltComplemento widget.
  FocusNode? textFieldAltComplementoFocusNode;
  TextEditingController? textFieldAltComplementoTextController;
  String? Function(BuildContext, String?)?
      textFieldAltComplementoTextControllerValidator;
  // State field(s) for TextFieldAltReferencia widget.
  FocusNode? textFieldAltReferenciaFocusNode;
  TextEditingController? textFieldAltReferenciaTextController;
  String? Function(BuildContext, String?)?
      textFieldAltReferenciaTextControllerValidator;
  // Stores action output result for [Backend Call - API (atualizaEndereco)] action in Button widget.
  ApiCallResponse? atualizaEnderecoResp;

  @override
  void initState(BuildContext context) {
    textFieldCEPaddTextControllerValidator =
        _textFieldCEPaddTextControllerValidator;
    textFieldLogradouroaddTextControllerValidator =
        _textFieldLogradouroaddTextControllerValidator;
    textFieldNumeroaddTextControllerValidator =
        _textFieldNumeroaddTextControllerValidator;
    textFieldBairroaddTextControllerValidator =
        _textFieldBairroaddTextControllerValidator;
    textFieldAltCEPTextControllerValidator =
        _textFieldAltCEPTextControllerValidator;
    textFieldAltLogradouroTextControllerValidator =
        _textFieldAltLogradouroTextControllerValidator;
    textFieldAltNumeroTextControllerValidator =
        _textFieldAltNumeroTextControllerValidator;
    textFieldAltBairroTextControllerValidator =
        _textFieldAltBairroTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();

    textFieldFocusNode4?.dispose();
    textController4?.dispose();

    textFieldFocusNode5?.dispose();
    textController5?.dispose();

    textFieldCEPaddFocusNode?.dispose();
    textFieldCEPaddTextController?.dispose();

    textFieldLogradouroaddFocusNode?.dispose();
    textFieldLogradouroaddTextController?.dispose();

    textFieldNumeroaddFocusNode?.dispose();
    textFieldNumeroaddTextController?.dispose();

    textFieldBairroaddFocusNode?.dispose();
    textFieldBairroaddTextController?.dispose();

    textFieldComplementoaddFocusNode?.dispose();
    textFieldComplementoaddTextController?.dispose();

    textFieldReferenciaaddFocusNode?.dispose();
    textFieldReferenciaaddTextController?.dispose();

    textFieldAltCEPFocusNode?.dispose();
    textFieldAltCEPTextController?.dispose();

    textFieldAltLogradouroFocusNode?.dispose();
    textFieldAltLogradouroTextController?.dispose();

    textFieldAltNumeroFocusNode?.dispose();
    textFieldAltNumeroTextController?.dispose();

    textFieldAltBairroFocusNode?.dispose();
    textFieldAltBairroTextController?.dispose();

    textFieldAltComplementoFocusNode?.dispose();
    textFieldAltComplementoTextController?.dispose();

    textFieldAltReferenciaFocusNode?.dispose();
    textFieldAltReferenciaTextController?.dispose();
  }

  /// Additional helper methods.
  Future waitForApiRequestCompleted1({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleter1?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }

  Future waitForApiRequestCompleted2({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = apiRequestCompleter2?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
