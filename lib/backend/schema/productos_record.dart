import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/structs/modelo_struct.dart';
import '/flutter_flow/flutter_flow_util.dart';

import 'index.dart';

class ProductosRecord extends FirestoreRecord {
  ProductosRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  double? _precio;
  double get precio => _precio ?? 0.0;
  bool hasPrecio() => _precio != null;

  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  bool hasCantidad() => _cantidad != null;

  bool? _activo;
  bool get activo => _activo ?? false;
  bool hasActivo() => _activo != null;

  DocumentReference? _categoria;
  DocumentReference? get categoria => _categoria;
  bool hasCategoria() => _categoria != null;

  ModeloStruct? _modelo;
  ModeloStruct get modelo => _modelo ?? ModeloStruct();
  bool hasModelo() => _modelo != null;

  DateTime? _fechaIngreso;
  DateTime? get fechaIngreso => _fechaIngreso;
  bool hasFechaIngreso() => _fechaIngreso != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
    _precio = castToType<double>(snapshotData['precio']);
    _cantidad = castToType<int>(snapshotData['cantidad']);
    _activo = snapshotData['activo'] as bool?;
    _categoria = snapshotData['categoria'] as DocumentReference?;
    _modelo = ModeloStruct.maybeFromMap(snapshotData['modelo']);
    _fechaIngreso = snapshotData['fecha_ingreso'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('productos');

  static Stream<ProductosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProductosRecord.fromSnapshot(s));

  static Future<ProductosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProductosRecord.fromSnapshot(s));

  static ProductosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProductosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProductosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProductosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProductosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProductosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProductosRecordData({
  String? nombre,
  String? descripcion,
  double? precio,
  int? cantidad,
  bool? activo,
  DocumentReference? categoria,
  ModeloStruct? modelo,
  DateTime? fechaIngreso,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'cantidad': cantidad,
      'activo': activo,
      'categoria': categoria,
      'fecha_ingreso': fechaIngreso,
    }.withoutNulls,
  );

  if (modelo != null) {
    firestoreData['modelo'] = modelo.toMap();
  }

  return firestoreData;
}

class ProductosRecordDocumentEquality implements Equality<ProductosRecord> {
  const ProductosRecordDocumentEquality();

  @override
  bool equals(ProductosRecord? e1, ProductosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.descripcion == e2?.descripcion &&
        e1?.precio == e2?.precio &&
        e1?.cantidad == e2?.cantidad &&
        e1?.activo == e2?.activo &&
        e1?.categoria == e2?.categoria &&
        e1?.modelo == e2?.modelo &&
        e1?.fechaIngreso == e2?.fechaIngreso;
  }

  @override
  int hash(ProductosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.descripcion,
        e?.precio,
        e?.cantidad,
        e?.activo,
        e?.categoria,
        e?.modelo,
        e?.fechaIngreso,
      ]);

  @override
  bool isValidKey(Object? o) => o is ProductosRecord;
}
