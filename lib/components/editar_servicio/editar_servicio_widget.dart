import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'editar_servicio_model.dart';
export 'editar_servicio_model.dart';

class EditarServicioWidget extends StatefulWidget {
  const EditarServicioWidget({
    super.key,
    required this.servicioRef,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    this.categoriaRef,
    required this.activo,
  });

  final DocumentReference servicioRef;
  final String nombre;
  final String descripcion;
  final double precio;
  final DocumentReference? categoriaRef;
  final bool activo;

  @override
  State<EditarServicioWidget> createState() => _EditarServicioWidgetState();
}

class _EditarServicioWidgetState extends State<EditarServicioWidget> {
  late EditarServicioModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditarServicioModel());

    _model.nombreController = TextEditingController(text: widget.nombre);
    _model.nombreFocusNode = FocusNode();
    _model.descripcionController =
        TextEditingController(text: widget.descripcion);
    _model.descripcionFocusNode = FocusNode();
    _model.precioController =
        TextEditingController(text: widget.precio.toStringAsFixed(2));
    _model.precioFocusNode = FocusNode();
    _model.activoValue = widget.activo;
    _model.categoriaSeleccionada = widget.categoriaRef;

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  InputDecoration _inputDec(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: FlutterFlowTheme.of(context).labelMedium.override(
            font: GoogleFonts.inter(),
            letterSpacing: 0.0,
          ),
      enabledBorder: OutlineInputBorder(
        borderSide:
            BorderSide(color: FlutterFlowTheme.of(context).alternate, width: 1.0),
        borderRadius: BorderRadius.circular(8.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide:
            BorderSide(color: FlutterFlowTheme.of(context).primary, width: 2.0),
        borderRadius: BorderRadius.circular(8.0),
      ),
      errorBorder: OutlineInputBorder(
        borderSide:
            BorderSide(color: FlutterFlowTheme.of(context).error, width: 1.0),
        borderRadius: BorderRadius.circular(8.0),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide:
            BorderSide(color: FlutterFlowTheme.of(context).error, width: 1.0),
        borderRadius: BorderRadius.circular(8.0),
      ),
      filled: true,
      fillColor: FlutterFlowTheme.of(context).primaryBackground,
    );
  }

  TextStyle get _bodyStyle =>
      FlutterFlowTheme.of(context).bodyMedium.override(
            font: GoogleFonts.inter(),
            letterSpacing: 0.0,
          );

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Modificar Servicio',
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                          font: GoogleFonts.interTight(),
                          letterSpacing: 0.0,
                        ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const Divider(),
              TextFormField(
                controller: _model.nombreController,
                focusNode: _model.nombreFocusNode,
                decoration: _inputDec('Nombre'),
                style: _bodyStyle,
              ),
              const SizedBox(height: 10.0),
              TextFormField(
                controller: _model.descripcionController,
                focusNode: _model.descripcionFocusNode,
                maxLines: 2,
                decoration: _inputDec('Descripción'),
                style: _bodyStyle,
              ),
              const SizedBox(height: 10.0),
              TextFormField(
                controller: _model.precioController,
                focusNode: _model.precioFocusNode,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: _inputDec('Precio'),
                style: _bodyStyle,
              ),
              const SizedBox(height: 10.0),
              StreamBuilder<List<CategoriasRecord>>(
                stream: queryCategoriasRecord(
                  queryBuilder: (q) => q.orderBy('nombre'),
                ),
                builder: (context, snapshot) {
                  final categorias = snapshot.data ?? [];
                  final ids = categorias.map((c) => c.reference.id).toSet();
                  final currentId = _model.categoriaSeleccionada?.id;
                  final safeValue = (currentId != null && ids.contains(currentId))
                      ? currentId
                      : null;
                  return DropdownButtonFormField<String>(
                    value: safeValue,
                    decoration: _inputDec('Categoría'),
                    items: categorias.map((cat) {
                      return DropdownMenuItem<String>(
                        value: cat.reference.id,
                        child: Text(cat.nombre, style: _bodyStyle),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        safeSetState(() {
                          _model.categoriaSeleccionada =
                              CategoriasRecord.collection.doc(value);
                        });
                      }
                    },
                  );
                },
              ),
              const SizedBox(height: 8.0),
              Row(
                children: [
                  Text('Activo', style: _bodyStyle),
                  Checkbox(
                    value: _model.activoValue,
                    onChanged: (v) =>
                        safeSetState(() => _model.activoValue = v ?? false),
                    activeColor: FlutterFlowTheme.of(context).primary,
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              FFButtonWidget(
                onPressed: () async {
                  final nombre = _model.nombreController?.text ?? '';
                  if (nombre.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Ingrese el nombre')),
                    );
                    return;
                  }
                  final precio = double.tryParse(
                          _model.precioController?.text ?? '0') ??
                      0.0;
                  await widget.servicioRef.update(
                    createServiciosRecordData(
                      nombre: nombre,
                      descripcion: _model.descripcionController?.text ?? '',
                      precio: precio,
                      categoria: _model.categoriaSeleccionada,
                      activo: _model.activoValue,
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Servicio modificado correctamente')),
                  );
                  Navigator.of(context).pop();
                },
                text: 'Modificar',
                options: FFButtonOptions(
                  height: 44.0,
                  padding: const EdgeInsetsDirectional.fromSTEB(
                      16.0, 0.0, 16.0, 0.0),
                  color: FlutterFlowTheme.of(context).primary,
                  textStyle:
                      FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.interTight(),
                            color: Colors.white,
                            letterSpacing: 0.0,
                          ),
                  elevation: 0.0,
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
