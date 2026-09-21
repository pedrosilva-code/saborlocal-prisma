import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'tela_endereco_widget.dart' show TelaEnderecoWidget;
import 'package:flutter/material.dart';

class TelaEnderecoModel extends FlutterFlowModel<TelaEnderecoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldCEP widget.
  FocusNode? textFieldCEPFocusNode;
  TextEditingController? textFieldCEPTextController;
  String? Function(BuildContext, String?)? textFieldCEPTextControllerValidator;
  // Stores action output result for [Backend Call - API (BuscaCep)] action in TextFieldCEP widget.
  ApiCallResponse? apiResult7n7;
  // State field(s) for TextFieldLogradouro widget.
  FocusNode? textFieldLogradouroFocusNode;
  TextEditingController? textFieldLogradouroTextController;
  String? Function(BuildContext, String?)?
      textFieldLogradouroTextControllerValidator;
  // State field(s) for TextFieldComplemento widget.
  FocusNode? textFieldComplementoFocusNode1;
  TextEditingController? textFieldComplementoTextController1;
  String? Function(BuildContext, String?)?
      textFieldComplementoTextController1Validator;
  // State field(s) for TextFieldBairro widget.
  FocusNode? textFieldBairroFocusNode;
  TextEditingController? textFieldBairroTextController;
  String? Function(BuildContext, String?)?
      textFieldBairroTextControllerValidator;
  // State field(s) for TextFieldComplemento widget.
  FocusNode? textFieldComplementoFocusNode2;
  TextEditingController? textFieldComplementoTextController2;
  String? Function(BuildContext, String?)?
      textFieldComplementoTextController2Validator;
  // State field(s) for TextFieldReferencia widget.
  FocusNode? textFieldReferenciaFocusNode;
  TextEditingController? textFieldReferenciaTextController;
  String? Function(BuildContext, String?)?
      textFieldReferenciaTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldCEPFocusNode?.dispose();
    textFieldCEPTextController?.dispose();

    textFieldLogradouroFocusNode?.dispose();
    textFieldLogradouroTextController?.dispose();

    textFieldComplementoFocusNode1?.dispose();
    textFieldComplementoTextController1?.dispose();

    textFieldBairroFocusNode?.dispose();
    textFieldBairroTextController?.dispose();

    textFieldComplementoFocusNode2?.dispose();
    textFieldComplementoTextController2?.dispose();

    textFieldReferenciaFocusNode?.dispose();
    textFieldReferenciaTextController?.dispose();
  }
}
