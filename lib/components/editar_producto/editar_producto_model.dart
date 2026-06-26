import 'package:cloud_firestore/cloud_firestore.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'editar_producto_widget.dart' show EditarProductoWidget;
import 'package:flutter/material.dart';

class EditarProductoModel extends FlutterFlowModel<EditarProductoWidget> {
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
