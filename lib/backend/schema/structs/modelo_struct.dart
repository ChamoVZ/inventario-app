import '/backend/schema/util/schema_util.dart';
import '/backend/schema/util/firestore_util.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ModeloStruct extends FFFirebaseStruct {
  ModeloStruct({
    String? marca,
    int? serie,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _marca = marca,
        _serie = serie,
        super(firestoreUtilData);

  String? _marca;
  String get marca => _marca ?? '';
  bool hasMarca() => _marca != null;

  int? _serie;
  int get serie => _serie ?? 0;
  bool hasSerie() => _serie != null;

  static ModeloStruct fromMap(Map<String, dynamic> data) => ModeloStruct(
        marca: data['marca'] as String?,
        serie: castToType<int>(data['serie']),
      );

  static ModeloStruct? maybeFromMap(dynamic data) =>
      data is Map ? ModeloStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'marca': _marca,
        'serie': _serie,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => toMap();

  static ModeloStruct fromSerializableMap(Map<String, dynamic> data) =>
      fromMap(data);

  @override
  String toString() => 'ModeloStruct(marca: $marca, serie: $serie)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ModeloStruct && other.marca == marca && other.serie == serie;
  }

  @override
  int get hashCode => Object.hash(marca, serie);
}

ModeloStruct createModeloStruct({
  String? marca,
  int? serie,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ModeloStruct(
      marca: marca,
      serie: serie,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );
