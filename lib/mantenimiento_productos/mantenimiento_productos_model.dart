import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'mantenimiento_productos_widget.dart' show MantenimientoProductosWidget;

class MantenimientoProductosModel
    extends FlutterFlowModel<MantenimientoProductosWidget> {
  late TabController tabBarController;
  int get tabBarCurrentIndex => tabBarController.index;

  FocusNode? nombreFocusNode;
  TextEditingController? nombreController;

  FocusNode? descripcionFocusNode;
  TextEditingController? descripcionController;

  FocusNode? precioFocusNode;
  TextEditingController? precioController;

  FocusNode? cantidadFocusNode;
  TextEditingController? cantidadController;

  FocusNode? marcaFocusNode;
  TextEditingController? marcaController;

  FocusNode? serieFocusNode;
  TextEditingController? serieController;

  bool activoValue = true;
  DocumentReference? categoriaSeleccionada;
  DateTime? fechaIngreso;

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
    cantidadFocusNode?.dispose();
    cantidadController?.dispose();
    marcaFocusNode?.dispose();
    marcaController?.dispose();
    serieFocusNode?.dispose();
    serieController?.dispose();
  }
}
