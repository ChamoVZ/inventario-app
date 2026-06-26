import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'mantenimiento_servicios_widget.dart' show MantenimientoServiciosWidget;

class MantenimientoServiciosModel
    extends FlutterFlowModel<MantenimientoServiciosWidget> {
  late TabController tabBarController;
  int get tabBarCurrentIndex => tabBarController.index;

  FocusNode? nombreFocusNode;
  TextEditingController? nombreController;

  FocusNode? descripcionFocusNode;
  TextEditingController? descripcionController;

  FocusNode? precioFocusNode;
  TextEditingController? precioController;

  bool activoValue = true;
  DocumentReference? categoriaSeleccionada;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController.dispose();
    nombreFocusNode?.dispose();
    nombreController?.dispose();
    descripcionFocusNode?.dispose();
    descripcionController?.dispose();
    precioFocusNode?.dispose();
    precioController?.dispose();
  }
}
