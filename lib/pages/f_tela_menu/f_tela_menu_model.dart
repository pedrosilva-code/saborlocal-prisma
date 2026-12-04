import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'f_tela_menu_widget.dart' show FTelaMenuWidget;
import 'package:flutter/material.dart';

class FTelaMenuModel extends FlutterFlowModel<FTelaMenuWidget> {
  ///  Local state fields for this page.

  String? textoBusca;

  bool chatAberto = false;

  bool digitando = false;

  bool erroEnvio = false;

  String? ultimaPendente;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (MenuProdutos)] action in F_TelaMenu widget.
  ApiCallResponse? todos;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // Stores action output result for [Backend Call - API (ApiBuscarProdutos)] action in TextField widget.
  ApiCallResponse? apiResultjcx;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Backend Call - API (ApiProdutosCategoria)] action in ChoiceChips widget.
  ApiCallResponse? resultadoCategoria;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // Stores action output result for [Backend Call - API (ChatBot)] action in IconButton widget.
  ApiCallResponse? chatBotResponse;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
