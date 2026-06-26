import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'editar_producto_model.dart';
export 'editar_producto_model.dart';

class EditarProductoWidget extends StatefulWidget {
  const EditarProductoWidget({
    super.key,
    required this.productoRef,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.cantidad,
    required this.marca,
    required this.serie,
    this.categoriaRef,
    required this.activo,
    this.fechaIngreso,
  });

  final DocumentReference productoRef;
  final String nombre;
  final String descripcion;
  final double precio;
  final int cantidad;
  final String marca;
  final int serie;
  final DocumentReference? categoriaRef;
  final bool activo;
  final DateTime? fechaIngreso;

  @override
  State<EditarProductoWidget> createState() => _EditarProductoWidgetState();
}

class _EditarProductoWidgetState extends State<EditarProductoWidget> {
  late EditarProductoModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditarProductoModel());

    _model.nombreController = TextEditingController(text: widget.nombre);
    _model.nombreFocusNode = FocusNode();
    _model.descripcionController =
        TextEditingController(text: widget.descripcion);
    _model.descripcionFocusNode = FocusNode();
    _model.precioController =
        TextEditingController(text: widget.precio.toStringAsFixed(2));
    _model.precioFocusNode = FocusNode();
    _model.cantidadController =
        TextEditingController(text: widget.cantidad.toString());
    _model.cantidadFocusNode = FocusNode();
    _model.marcaController = TextEditingController(text: widget.marca);
    _model.marcaFocusNode = FocusNode();
    _model.serieController =
        TextEditingController(text: widget.serie.toString());
    _model.serieFocusNode = FocusNode();
    _model.activoValue = widget.activo;
    _model.categoriaSeleccionada = widget.categoriaRef;
    _model.fechaIngreso = widget.fechaIngreso;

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
                    'Modificar Producto',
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
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _model.precioController,
                      focusNode: _model.precioFocusNode,
                      keyboardType: const TextInputType.numberWithOptions(
                          decimal: true),
                      decoration: _inputDec('Precio'),
                      style: _bodyStyle,
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: TextFormField(
                      controller: _model.cantidadController,
                      focusNode: _model.cantidadFocusNode,
                      keyboardType: TextInputType.number,
                      decoration: _inputDec('Cantidad'),
                      style: _bodyStyle,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10.0),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _model.marcaController,
                      focusNode: _model.marcaFocusNode,
                      decoration: _inputDec('Marca'),
                      style: _bodyStyle,
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: TextFormField(
                      controller: _model.serieController,
                      focusNode: _model.serieFocusNode,
                      keyboardType: TextInputType.number,
                      decoration: _inputDec('Serie'),
                      style: _bodyStyle,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10.0),
              _buildCategoriaDropdown(),
              const SizedBox(height: 10.0),
              _buildFechaPicker(),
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
                  final cantidad = int.tryParse(
                          _model.cantidadController?.text ?? '0') ??
                      0;
                  final serie =
                      int.tryParse(_model.serieController?.text ?? '0') ?? 0;

                  final data = createProductosRecordData(
                    nombre: nombre,
                    descripcion: _model.descripcionController?.text ?? '',
                    precio: precio,
                    cantidad: cantidad,
                    activo: _model.activoValue,
                    categoria: _model.categoriaSeleccionada,
                    modelo: createModeloStruct(
                      marca: _model.marcaController?.text ?? '',
                      serie: serie,
                    ),
                    fechaIngreso: _model.fechaIngreso,
                  );

                  await widget.productoRef.update(data);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Producto modificado correctamente')),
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

  Widget _buildCategoriaDropdown() {
    return StreamBuilder<List<CategoriasRecord>>(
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
    );
  }

  Widget _buildFechaPicker() {
    final fechaStr = _model.fechaIngreso != null
        ? DateFormat('dd/MM/yyyy').format(_model.fechaIngreso!)
        : 'Seleccionar fecha';
    return InkWell(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: _model.fechaIngreso ?? DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (picked != null) {
          safeSetState(() => _model.fechaIngreso = picked);
        }
      },
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).primaryBackground,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(
              color: FlutterFlowTheme.of(context).alternate, width: 1.0),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_today,
                color: FlutterFlowTheme.of(context).secondaryText, size: 18.0),
            const SizedBox(width: 8.0),
            Text(
              'Fecha: $fechaStr',
              style: _model.fechaIngreso != null
                  ? _bodyStyle
                  : FlutterFlowTheme.of(context).labelMedium.override(
                        font: GoogleFonts.inter(),
                        letterSpacing: 0.0,
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
