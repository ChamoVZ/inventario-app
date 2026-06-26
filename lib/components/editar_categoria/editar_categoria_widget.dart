import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'editar_categoria_model.dart';
export 'editar_categoria_model.dart';

class EditarCategoriaWidget extends StatefulWidget {
  const EditarCategoriaWidget({
    super.key,
    required this.categoriaRef,
    required this.nombre,
    required this.descripcion,
    required this.activo,
  });

  final DocumentReference categoriaRef;
  final String nombre;
  final String descripcion;
  final bool activo;

  @override
  State<EditarCategoriaWidget> createState() => _EditarCategoriaWidgetState();
}

class _EditarCategoriaWidgetState extends State<EditarCategoriaWidget> {
  late EditarCategoriaModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditarCategoriaModel());

    _model.nombreController =
        TextEditingController(text: widget.nombre);
    _model.nombreFocusNode = FocusNode();

    _model.descripcionController =
        TextEditingController(text: widget.descripcion);
    _model.descripcionFocusNode = FocusNode();

    _model.activoValue = widget.activo;

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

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
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Modificar Categoría',
                  style:
                      FlutterFlowTheme.of(context).headlineSmall.override(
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
            const SizedBox(height: 8.0),
            TextFormField(
              controller: _model.nombreController,
              focusNode: _model.nombreFocusNode,
              decoration: InputDecoration(
                labelText: 'Nombre',
                labelStyle:
                    FlutterFlowTheme.of(context).labelMedium.override(
                          font: GoogleFonts.inter(),
                          letterSpacing: 0.0,
                        ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 1.0),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).primary, width: 2.0),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).error, width: 1.0),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).error, width: 1.0),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                filled: true,
                fillColor: FlutterFlowTheme.of(context).primaryBackground,
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(),
                    letterSpacing: 0.0,
                  ),
            ),
            const SizedBox(height: 12.0),
            TextFormField(
              controller: _model.descripcionController,
              focusNode: _model.descripcionFocusNode,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Descripción',
                labelStyle:
                    FlutterFlowTheme.of(context).labelMedium.override(
                          font: GoogleFonts.inter(),
                          letterSpacing: 0.0,
                        ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 1.0),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).primary, width: 2.0),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).error, width: 1.0),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).error, width: 1.0),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                filled: true,
                fillColor: FlutterFlowTheme.of(context).primaryBackground,
              ),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(),
                    letterSpacing: 0.0,
                  ),
            ),
            const SizedBox(height: 8.0),
            Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  'Activo',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(),
                        letterSpacing: 0.0,
                      ),
                ),
                Checkbox(
                  value: _model.activoValue,
                  onChanged: (value) {
                    safeSetState(() => _model.activoValue = value ?? false);
                  },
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
                await widget.categoriaRef.update(
                  createCategoriasRecordData(
                    nombre: nombre,
                    descripcion: _model.descripcionController?.text ?? '',
                    activo: _model.activoValue,
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Categoría modificada correctamente')),
                );
                Navigator.of(context).pop();
              },
              text: 'Modificar',
              options: FFButtonOptions(
                height: 44.0,
                padding:
                    const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                color: FlutterFlowTheme.of(context).primary,
                textStyle: FlutterFlowTheme.of(context).titleSmall.override(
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
    );
  }
}
