import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/components/editar_categoria/editar_categoria_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'mantenimiento_categorias_model.dart';
export 'mantenimiento_categorias_model.dart';

class MantenimientoCategoriasWidget extends StatefulWidget {
  const MantenimientoCategoriasWidget({super.key});

  static String routeName = 'mantenimientoCategorias';
  static String routePath = '/mantenimientoCategorias';

  @override
  State<MantenimientoCategoriasWidget> createState() =>
      _MantenimientoCategoriasWidgetState();
}

class _MantenimientoCategoriasWidgetState
    extends State<MantenimientoCategoriasWidget>
    with TickerProviderStateMixin {
  late MantenimientoCategoriasModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MantenimientoCategoriasModel());

    _model.tabBarController = TabController(length: 4, vsync: this);
    _model.tabBarController.addListener(() => safeSetState(() {}));

    _model.nombreController ??= TextEditingController();
    _model.nombreFocusNode ??= FocusNode();

    _model.descripcionController ??= TextEditingController();
    _model.descripcionFocusNode ??= FocusNode();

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
    safeSetState(() {
      _model.activoValue = true;
    });
  }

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
            'Mantenimiento Categorías',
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
              decoration: InputDecoration(
                labelText: 'Nombre',
                hintText: 'Nombre de la categoría',
                labelStyle:
                    FlutterFlowTheme.of(context).labelMedium.override(
                          font: GoogleFonts.inter(),
                          letterSpacing: 0.0,
                        ),
                hintStyle:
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
                fillColor: FlutterFlowTheme.of(context).secondaryBackground,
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
                hintText: 'Descripción de la categoría',
                labelStyle:
                    FlutterFlowTheme.of(context).labelMedium.override(
                          font: GoogleFonts.inter(),
                          letterSpacing: 0.0,
                        ),
                hintStyle:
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
                fillColor: FlutterFlowTheme.of(context).secondaryBackground,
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
                final descripcion = _model.descripcionController?.text ?? '';
                if (nombre.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Ingrese el nombre')),
                  );
                  return;
                }
                await CategoriasRecord.collection.add(
                  createCategoriasRecordData(
                    nombre: nombre,
                    descripcion: descripcion,
                    activo: _model.activoValue,
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Categoría insertada correctamente')),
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

  Widget _buildConsultarTab() {
    return StreamBuilder<List<CategoriasRecord>>(
      stream: queryCategoriasRecord(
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
        final categorias = snapshot.data!;
        if (categorias.isEmpty) {
          return Center(
            child: Text(
              'No hay categorías registradas',
              style: FlutterFlowTheme.of(context).bodyMedium,
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: categorias.length,
          itemBuilder: (context, index) {
            final cat = categorias[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4.0),
              child: ListTile(
                title: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Nombre: ',
                        style: FlutterFlowTheme.of(context)
                            .bodyMedium
                            .override(
                              font: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold),
                              letterSpacing: 0.0,
                            ),
                      ),
                      TextSpan(
                        text: cat.nombre,
                        style: FlutterFlowTheme.of(context)
                            .bodyMedium
                            .override(
                              font: GoogleFonts.inter(),
                              letterSpacing: 0.0,
                            ),
                      ),
                    ],
                  ),
                ),
                subtitle: Text(
                  cat.descripcion,
                  style: FlutterFlowTheme.of(context).bodySmall.override(
                        font: GoogleFonts.inter(),
                        letterSpacing: 0.0,
                      ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Activo',
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            font: GoogleFonts.inter(),
                            letterSpacing: 0.0,
                          ),
                    ),
                    Checkbox(
                      value: cat.activo,
                      onChanged: null,
                      activeColor: FlutterFlowTheme.of(context).primary,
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
    return StreamBuilder<List<CategoriasRecord>>(
      stream: queryCategoriasRecord(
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
        final categorias = snapshot.data!;
        if (categorias.isEmpty) {
          return Center(
            child: Text(
              'No hay categorías registradas',
              style: FlutterFlowTheme.of(context).bodyMedium,
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: categorias.length,
          itemBuilder: (context, index) {
            final cat = categorias[index];
            return Dismissible(
              key: Key(cat.reference.id),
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
                    content: Text(
                        '¿Eliminar la categoría "${cat.nombre}"?'),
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
                await cat.reference.delete();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(
                          'Categoría "${cat.nombre}" eliminada')),
                );
              },
              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 4.0),
                child: ListTile(
                  title: Text(
                    cat.nombre,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(),
                          letterSpacing: 0.0,
                        ),
                  ),
                  subtitle: Text(
                    cat.descripcion,
                    style: FlutterFlowTheme.of(context).bodySmall.override(
                          font: GoogleFonts.inter(),
                          letterSpacing: 0.0,
                        ),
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
    return StreamBuilder<List<CategoriasRecord>>(
      stream: queryCategoriasRecord(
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
        final categorias = snapshot.data!;
        if (categorias.isEmpty) {
          return Center(
            child: Text(
              'No hay categorías registradas',
              style: FlutterFlowTheme.of(context).bodyMedium,
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: categorias.length,
          itemBuilder: (context, index) {
            final cat = categorias[index];
            return Dismissible(
              key: Key('mod_${cat.reference.id}'),
              direction: DismissDirection.endToStart,
              confirmDismiss: (direction) async {
                await showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => Padding(
                    padding: MediaQuery.viewInsetsOf(context),
                    child: EditarCategoriaWidget(
                      categoriaRef: cat.reference,
                      nombre: cat.nombre,
                      descripcion: cat.descripcion,
                      activo: cat.activo,
                    ),
                  ),
                );
                return false;
              },
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20.0),
                color: FlutterFlowTheme.of(context).secondary,
                child: const Icon(Icons.edit, color: Colors.white),
              ),
              child: Card(
                margin: const EdgeInsets.symmetric(vertical: 4.0),
                child: ListTile(
                  title: Text(
                    cat.nombre,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(),
                          letterSpacing: 0.0,
                        ),
                  ),
                  subtitle: Text(
                    cat.descripcion,
                    style: FlutterFlowTheme.of(context).bodySmall.override(
                          font: GoogleFonts.inter(),
                          letterSpacing: 0.0,
                        ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.swipe_left, color: Colors.grey),
                      const SizedBox(width: 4.0),
                      IconButton(
                        icon: Icon(Icons.edit,
                            color: FlutterFlowTheme.of(context).secondary),
                        onPressed: () async {
                          await showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) => Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: EditarCategoriaWidget(
                                categoriaRef: cat.reference,
                                nombre: cat.nombre,
                                descripcion: cat.descripcion,
                                activo: cat.activo,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
