import 'package:cloud_firestore/cloud_firestore.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'editar_servicio_widget.dart' show EditarServicioWidget;
import 'package:flutter/material.dart';

class EditarServicioModel extends FlutterFlowModel<EditarServicioWidget> {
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
    nombreFocusNode?.dispose();
    nombreController?.dispose();
    descripcionFocusNode?.dispose();
    descripcionController?.dispose();
    precioFocusNode?.dispose();
    precioController?.dispose();
  }
}
