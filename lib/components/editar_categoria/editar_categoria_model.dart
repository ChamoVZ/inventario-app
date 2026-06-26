import '/flutter_flow/flutter_flow_util.dart';
import 'editar_categoria_widget.dart' show EditarCategoriaWidget;
import 'package:flutter/material.dart';

class EditarCategoriaModel extends FlutterFlowModel<EditarCategoriaWidget> {
  FocusNode? nombreFocusNode;
  TextEditingController? nombreController;
  String? Function(BuildContext, String?)? nombreControllerValidator;

  FocusNode? descripcionFocusNode;
  TextEditingController? descripcionController;
  String? Function(BuildContext, String?)? descripcionControllerValidator;

  bool activoValue = true;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nombreFocusNode?.dispose();
    nombreController?.dispose();
    descripcionFocusNode?.dispose();
    descripcionController?.dispose();
  }
}
