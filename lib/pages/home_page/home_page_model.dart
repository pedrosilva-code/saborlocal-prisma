import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for text-email widget.
  FocusNode? textEmailFocusNode;
  TextEditingController? textEmailTextController;
  String? Function(BuildContext, String?)? textEmailTextControllerValidator;
  // State field(s) for text-senha widget.
  FocusNode? textSenhaFocusNode;
  TextEditingController? textSenhaTextController;
  late bool textSenhaVisibility;
  String? Function(BuildContext, String?)? textSenhaTextControllerValidator;

  @override
  void initState(BuildContext context) {
    textSenhaVisibility = false;
  }

  @override
  void dispose() {
    textEmailFocusNode?.dispose();
    textEmailTextController?.dispose();

    textSenhaFocusNode?.dispose();
    textSenhaTextController?.dispose();
  }
}
