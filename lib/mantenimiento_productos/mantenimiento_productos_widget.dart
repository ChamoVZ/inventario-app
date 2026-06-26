import 'package:intl/intl.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/components/editar_producto/editar_producto_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'mantenimiento_productos_model.dart';
export 'mantenimiento_productos_model.dart';

class MantenimientoProductosWidget extends StatefulWidget {
  const MantenimientoProductosWidget({super.key});

  static String routeName = 'mantenimientoProductos';
  static String routePath = '/mantenimientoProductos';

  @override
  State<MantenimientoProductosWidget> createState() =>
      _MantenimientoProductosWidgetState();
}

class _MantenimientoProductosWidgetState
    extends State<MantenimientoProductosWidget>
    with TickerProviderStateMixin {
  late MantenimientoProductosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MantenimientoProductosModel());

    _model.tabBarController = TabController(length: 4, vsync: this);
    _model.tabBarController.addListener(() => safeSetState(() {}));

    _model.nombreController ??= TextEditingController();
    _model.nombreFocusNode ??= FocusNode();
    _model.descripcionController ??= TextEditingController();
    _model.descripcionFocusNode ??= FocusNode();
    _model.precioController ??= TextEditingController();
    _model.precioFocusNode ??= FocusNode();
    _model.cantidadController ??= TextEditingController();
    _model.cantidadFocusNode ??= FocusNode();
    _model.marcaController ??= TextEditingController();
    _model.marcaFocusNode ??= FocusNode();
    _model.serieController ??= TextEditingController();
    _model.serieFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  void _limpiarFormulario() {
    _model.nombreController?.clear();
    _model.descripcionController?.clear();
    _model.precioController?.clear();
    _model.cantidadController?.clear();
    _model.marcaController?.clear();
    _model.serieController?.clear();
    safeSetState(() {
      _model.activoValue = true;
      _model.categoriaSeleccionada = null;
      _model.fechaIngreso = null;
    });
  }

  InputDecoration _inputDec(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: FlutterFlowTheme.of(context).labelMedium.override(
            font: GoogleFonts.inter(),
            letterSpacing: 0.0,
          ),
      hintStyle: FlutterFlowTheme.of(context).labelMedium.override(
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
      fillColor: FlutterFlowTheme.of(context).secondaryBackground,
    );
  }

  TextStyle get _bodyStyle =>
      FlutterFlowTheme.of(context).bodyMedium.override(
            font: GoogleFonts.inter(),
            letterSpacing: 0.0,
          );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: true,
          title: Text(
            'Mantenimiento Productos',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  font: GoogleFonts.interTight(),
                  color: Colors.white,
                  fontSize: 20.0,
                  letterSpacing: 0.0,
                ),
          ),
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              TabBar(
                controller: _model.tabBarController,
                labelColor: FlutterFlowTheme.of(context).primaryText,
                unselectedLabelColor:
                    FlutterFlowTheme.of(context).secondaryText,
                labelStyle:
                    FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.interTight(),
                          letterSpacing: 0.0,
                        ),
                unselectedLabelStyle:
                    FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.interTight(),
                          letterSpacing: 0.0,
                        ),
                indicatorColor: FlutterFlowTheme.of(context).primary,
                indicatorWeight: 3.0,
                tabs: const [
                  Tab(text: 'Insertar'),
                  Tab(text: 'Consultar'),
                  Tab(text: 'Eliminar'),
                  Tab(text: 'Modificar'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _model.tabBarController,
                  children: [
                    _buildInsertarTab(),
                    _buildConsultarTab(),
                    _buildEliminarTab(),
                    _buildModificarTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInsertarTab() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8.0),
            TextFormField(
              controller: _model.nombreController,
              focusNode: _model.nombreFocusNode,
              decoration: _inputDec('Nombre', 'Nombre del producto'),
              style: _bodyStyle,
            ),
            const SizedBox(height: 10.0),
            TextFormField(
              controller: _model.descripcionController,
              focusNode: _model.descripcionFocusNode,
              maxLines: 2,
              decoration: _inputDec('Descripción', 'Descripción del producto'),
              style: _bodyStyle,
            ),
            const SizedBox(height: 10.0),
            TextFormField(
              controller: _model.precioController,
              focusNode: _model.precioFocusNode,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: _inputDec('Precio', '0.00'),
              style: _bodyStyle,
            ),
            const SizedBox(height: 10.0),
            TextFormField(
              controller: _model.cantidadController,
              focusNode: _model.cantidadFocusNode,
              keyboardType: TextInputType.number,
              decoration: _inputDec('Cantidad', '0'),
              style: _bodyStyle,
            ),
            const SizedBox(height: 10.0),
            Text(
              'Modelo',
              style: FlutterFlowTheme.of(context).labelLarge.override(
                    font: GoogleFonts.inter(),
                    letterSpacing: 0.0,
                  ),
            ),
            const SizedBox(height: 6.0),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _model.marcaController,
                    focusNode: _model.marcaFocusNode,
                    decoration: _inputDec('Marca', 'Marca'),
                    style: _bodyStyle,
                  ),
                ),
                const SizedBox(width: 10.0),
                Expanded(
                  child: TextFormField(
                    controller: _model.serieController,
                    focusNode: _model.serieFocusNode,
                    keyboardType: TextInputType.number,
                    decoration: _inputDec('Serie', '0'),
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
                final precio =
                    double.tryParse(_model.precioController?.text ?? '0') ??
                        0.0;
                final cantidad =
                    int.tryParse(_model.cantidadController?.text ?? '0') ?? 0;
                final serie =
                    int.tryParse(_model.serieController?.text ?? '0') ?? 0;
                await ProductosRecord.collection.add(
                  createProductosRecordData(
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
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Producto insertado correctamente')),
                );
                _limpiarFormulario();
              },
              text: 'Insertar',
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

  Widget _buildCategoriaDropdown() {
    return StreamBuilder<List<CategoriasRecord>>(
      stream: queryCategoriasRecord(
        queryBuilder: (q) => q.orderBy('nombre'),
      ),
      builder: (context, snapshot) {
        final categorias = snapshot.data ?? [];
        return DropdownButtonFormField<String>(
          value: _model.categoriaSeleccionada?.id,
          decoration: _inputDec('Categoría', 'Seleccione categoría'),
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
          color: FlutterFlowTheme.of(context).secondaryBackground,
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
              'Fecha de ingreso: $fechaStr',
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

  Widget _buildConsultarTab() {
    return StreamBuilder<List<ProductosRecord>>(
      stream: queryProductosRecord(
        queryBuilder: (q) => q.orderBy('nombre'),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(
              color: FlutterFlowTheme.of(context).primary,
            ),
          );
        }
        final productos = snapshot.data!;
        if (productos.isEmpty) {
          return Center(
            child: Text(
              'No hay productos registrados',
              style: FlutterFlowTheme.of(context).bodyMedium,
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: productos.length,
          itemBuilder: (context, index) {
            final prod = productos[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4.0),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Nombre: ',
                            style: _bodyStyle.copyWith(
                                fontWeight: FontWeight.bold),
                          ),
                          TextSpan(text: prod.nombre, style: _bodyStyle),
                        ],
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Precio: ',
                            style: _bodyStyle.copyWith(
                                fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text: prod.precio.toStringAsFixed(2),
                            style: _bodyStyle,
                          ),
                        ],
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Cantidad: ',
                            style: _bodyStyle.copyWith(
                                fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text: prod.cantidad.toString(),
                            style: _bodyStyle,
                          ),
                        ],
                      ),
                    ),
                    if (prod.hasModelo()) ...[
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Marca: ',
                              style: _bodyStyle.copyWith(
                                  fontWeight: FontWeight.bold),
                            ),
                            TextSpan(
                                text: prod.modelo.marca, style: _bodyStyle),
                          ],
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Serie: ',
                              style: _bodyStyle.copyWith(
                                  fontWeight: FontWeight.bold),
                            ),
                            TextSpan(
                                text: prod.modelo.serie.toString(),
                                style: _bodyStyle),
                          ],
                        ),
                      ),
                    ],
                    if (prod.hasFechaIngreso())
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Fecha ingreso: ',
                              style: _bodyStyle.copyWith(
                                  fontWeight: FontWeight.bold),
                            ),
                            TextSpan(
                              text: DateFormat('dd/MM/yyyy')
                                  .format(prod.fechaIngreso!),
                              style: _bodyStyle,
                            ),
                          ],
                        ),
                      ),
                    Row(
                      children: [
                        Text('Activo',
                            style: _bodyStyle.copyWith(
                                fontWeight: FontWeight.bold)),
                        Checkbox(
                          value: prod.activo,
                          onChanged: null,
                          activeColor: FlutterFlowTheme.of(context).primary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEliminarTab() {
    return StreamBuilder<List<ProductosRecord>>(
      stream: queryProductosRecord(
        queryBuilder: (q) => q.orderBy('nombre'),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(
              color: FlutterFlowTheme.of(context).primary,
            ),
          );
        }
        final productos = snapshot.data!;
        if (productos.isEmpty) {
          return Center(
            child: Text(
              'No hay productos registrados',
              style: FlutterFlowTheme.of(context).bodyMedium,
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: productos.length,
          itemBuilder: (context, index) {
            final prod = productos[index];
            return Dismissible(
              key: Key(prod.reference.id),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20.0),
                color: FlutterFlowTheme.of(context).error,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              confirmDismiss: (direction) async {
                return await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Confirmar eliminación'),
                    content: Text('¿Eliminar el producto "${prod.nombre}"?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(false),
                        child: const Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(true),
                        child: const Text('Eliminar'),
                      ),
                    ],
                  ),
                );
              },
              onDismissed: (direction) async {
                await prod.reference.delete();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content:
                          Text('Producto "${prod.nombre}" eliminado')),
                );
              },
              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 4.0),
                child: ListTile(
                  title: Text(prod.nombre, style: _bodyStyle),
                  subtitle: Text(
                      'Precio: ${prod.precio.toStringAsFixed(2)} | Cant: ${prod.cantidad}',
                      style: FlutterFlowTheme.of(context).bodySmall),
                  trailing: const Icon(Icons.swipe_left, color: Colors.grey),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildModificarTab() {
    return StreamBuilder<List<ProductosRecord>>(
      stream: queryProductosRecord(
        queryBuilder: (q) => q.orderBy('nombre'),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(
              color: FlutterFlowTheme.of(context).primary,
            ),
          );
        }
        final productos = snapshot.data!;
        if (productos.isEmpty) {
          return Center(
            child: Text(
              'No hay productos registrados',
              style: FlutterFlowTheme.of(context).bodyMedium,
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: productos.length,
          itemBuilder: (context, index) {
            final prod = productos[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4.0),
              child: ListTile(
                title: Text(prod.nombre, style: _bodyStyle),
                subtitle: Text(
                    'Precio: ${prod.precio.toStringAsFixed(2)} | Cant: ${prod.cantidad}',
                    style: FlutterFlowTheme.of(context).bodySmall),
                trailing: IconButton(
                  icon: Icon(Icons.edit,
                      color: FlutterFlowTheme.of(context).secondary),
                  onPressed: () async {
                    await showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) => Padding(
                        padding: MediaQuery.viewInsetsOf(context),
                        child: EditarProductoWidget(
                          productoRef: prod.reference,
                          nombre: prod.nombre,
                          descripcion: prod.descripcion,
                          precio: prod.precio,
                          cantidad: prod.cantidad,
                          marca: prod.modelo.marca,
                          serie: prod.modelo.serie,
                          categoriaRef: prod.categoria,
                          activo: prod.activo,
                          fechaIngreso: prod.fechaIngreso,
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}
