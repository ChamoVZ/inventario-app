import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'mantenimiento_categorias_widget.dart' show MantenimientoCategoriasWidget;

class MantenimientoCategoriasModel
    extends FlutterFlowModel<MantenimientoCategoriasWidget> {
  late TabController tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController.index;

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
    tabBarController.dispose();
    nombreFocusNode?.dispose();
    nombreController?.dispose();
    descripcionFocusNode?.dispose();
    descripcionController?.dispose();
  }
}
