import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'g_tela_detalhes_produto_widget.dart' show GTelaDetalhesProdutoWidget;
import 'package:flutter/material.dart';

class GTelaDetalhesProdutoModel
    extends FlutterFlowModel<GTelaDetalhesProdutoWidget> {
  ///  Local state fields for this page.

  int quantidade = 1;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
