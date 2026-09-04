import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'cadastro_page_widget.dart' show CadastroPageWidget;
import 'package:flutter/material.dart';

class CadastroPageModel extends FlutterFlowModel<CadastroPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for campo-nome widget.
  FocusNode? campoNomeFocusNode;
  TextEditingController? campoNomeTextController;
  String? Function(BuildContext, String?)? campoNomeTextControllerValidator;
  // State field(s) for campo-email widget.
  FocusNode? campoEmailFocusNode;
  TextEditingController? campoEmailTextController;
  String? Function(BuildContext, String?)? campoEmailTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    campoNomeFocusNode?.dispose();
    campoNomeTextController?.dispose();

    campoEmailFocusNode?.dispose();
    campoEmailTextController?.dispose();
  }
}
