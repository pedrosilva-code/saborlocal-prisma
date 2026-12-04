import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'j_tela_historico_pedidos_widget.dart' show JTelaHistoricoPedidosWidget;
import 'package:flutter/material.dart';

class JTelaHistoricoPedidosModel
    extends FlutterFlowModel<JTelaHistoricoPedidosWidget> {
  ///  Local state fields for this page.

  bool buscaAtiva = false;

  dynamic pedidoBuscado;

  bool naoEncontrado = false;

  List<dynamic> listaPedidos = [];
  void addToListaPedidos(dynamic item) => listaPedidos.add(item);
  void removeFromListaPedidos(dynamic item) => listaPedidos.remove(item);
  void removeAtIndexFromListaPedidos(int index) => listaPedidos.removeAt(index);
  void insertAtIndexInListaPedidos(int index, dynamic item) =>
      listaPedidos.insert(index, item);
  void updateListaPedidosAtIndex(int index, Function(dynamic) updateFn) =>
      listaPedidos[index] = updateFn(listaPedidos[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (ApiHistoricoPedidos)] action in J_TelaHistoricoPedidos widget.
  ApiCallResponse? resultadoLista;
  // Stores action output result for [Backend Call - API (ApiHistoricoPedidos)] action in J_TelaHistoricoPedidos widget.
  ApiCallResponse? resultadoLista2;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - API (listarPedido)] action in IconButton widget.
  ApiCallResponse? resultadoBusca;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
