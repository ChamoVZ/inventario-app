import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/components/editar_servicio/editar_servicio_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'mantenimiento_servicios_model.dart';
export 'mantenimiento_servicios_model.dart';

class MantenimientoServiciosWidget extends StatefulWidget {
  const MantenimientoServiciosWidget({super.key});

  static String routeName = 'mantenimientoServicios';
  static String routePath = '/mantenimientoServicios';

  @override
  State<MantenimientoServiciosWidget> createState() =>
      _MantenimientoServiciosWidgetState();
}

class _MantenimientoServiciosWidgetState
    extends State<MantenimientoServiciosWidget>
    with TickerProviderStateMixin {
  late MantenimientoServiciosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MantenimientoServiciosModel());

    _model.tabBarController = TabController(length: 4, vsync: this);
    _model.tabBarController.addListener(() => safeSetState(() {}));

    _model.nombreController ??= TextEditingController();
    _model.nombreFocusNode ??= FocusNode();
    _model.descripcionController ??= TextEditingController();
    _model.descripcionFocusNode ??= FocusNode();
    _model.precioController ??= TextEditingController();
    _model.precioFocusNode ??= FocusNode();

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
    safeSetState(() {
      _model.activoValue = true;
      _model.categoriaSeleccionada = null;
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
            'Mantenimiento Servicios',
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
            const SizedBox(height: 12.0),
            TextFormField(
              controller: _model.nombreController,
              focusNode: _model.nombreFocusNode,
              decoration: _inputDec('Nombre', 'Nombre del servicio'),
              style: _bodyStyle,
            ),
            const SizedBox(height: 10.0),
            TextFormField(
              controller: _model.descripcionController,
              focusNode: _model.descripcionFocusNode,
              maxLines: 2,
              decoration: _inputDec('Descripción', 'Descripción del servicio'),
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
            _buildCategoriaDropdown(),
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
                await ServiciosRecord.collection.add(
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
                      content: Text('Servicio insertado correctamente')),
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

  Widget _buildConsultarTab() {
    return StreamBuilder<List<ServiciosRecord>>(
      stream: queryServiciosRecord(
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
        final servicios = snapshot.data!;
        if (servicios.isEmpty) {
          return Center(
            child: Text(
              'No hay servicios registrados',
              style: FlutterFlowTheme.of(context).bodyMedium,
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: servicios.length,
          itemBuilder: (context, index) {
            final serv = servicios[index];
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
                          TextSpan(text: serv.nombre, style: _bodyStyle),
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
                            text: serv.precio.toStringAsFixed(2),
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
                          value: serv.activo,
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
    return StreamBuilder<List<ServiciosRecord>>(
      stream: queryServiciosRecord(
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
        final servicios = snapshot.data!;
        if (servicios.isEmpty) {
          return Center(
            child: Text(
              'No hay servicios registrados',
              style: FlutterFlowTheme.of(context).bodyMedium,
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: servicios.length,
          itemBuilder: (context, index) {
            final serv = servicios[index];
            return Dismissible(
              key: Key(serv.reference.id),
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
                    content:
                        Text('¿Eliminar el servicio "${serv.nombre}"?'),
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
                await serv.reference.delete();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content:
                          Text('Servicio "${serv.nombre}" eliminado')),
                );
              },
              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 4.0),
                child: ListTile(
                  title: Text(serv.nombre, style: _bodyStyle),
                  subtitle: Text(
                    'Precio: ${serv.precio.toStringAsFixed(2)}',
                    style: FlutterFlowTheme.of(context).bodySmall,
                  ),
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
    return StreamBuilder<List<ServiciosRecord>>(
      stream: queryServiciosRecord(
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
        final servicios = snapshot.data!;
        if (servicios.isEmpty) {
          return Center(
            child: Text(
              'No hay servicios registrados',
              style: FlutterFlowTheme.of(context).bodyMedium,
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: servicios.length,
          itemBuilder: (context, index) {
            final serv = servicios[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4.0),
              child: ListTile(
                title: Text(serv.nombre, style: _bodyStyle),
                subtitle: Text(
                  'Precio: ${serv.precio.toStringAsFixed(2)}',
                  style: FlutterFlowTheme.of(context).bodySmall,
                ),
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
                        child: EditarServicioWidget(
                          servicioRef: serv.reference,
                          nombre: serv.nombre,
                          descripcion: serv.descripcion,
                          precio: serv.precio,
                          categoriaRef: serv.categoria,
                          activo: serv.activo,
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
