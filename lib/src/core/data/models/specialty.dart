import 'package:work_schedule/src/core/data/models/model.dart';
import 'package:work_schedule/src/core/data/repositories/specialty_repository.dart';

class Specialty extends Model {
  int _id = Model.idForCreating;

  @override
  get id => _id;
  String name;

  Specialty({ required this.name });

  factory Specialty.fromMap(Map<String, dynamic> map) {
    Specialty specialty = Specialty(
      name: map[SpecialtyRepository.columnName],
    );
    dynamic specialtyId = map[SpecialtyRepository.columnId];

    if (specialtyId.runtimeType != int) {
      specialtyId = int.parse(map[SpecialtyRepository.columnId]);
    }

    specialty._id = specialtyId;

    return specialty;
  }

  factory Specialty.fromMapWithAlias(Map<String, dynamic> map) {
    SpecialtyRepository specialtyRepository = SpecialtyRepository();
    Specialty specialty = Specialty(
      name: map['${specialtyRepository.joinAlias}.name'],
    );
    specialty._id = map['${specialtyRepository.joinAlias}.id'];

    return specialty;
  }

  @override
  Map<String, dynamic> toMap() {
    Map<String, dynamic> map = {
      SpecialtyRepository.columnName: name,
    };

    if (_id != Model.idForCreating) {
      map[SpecialtyRepository.columnId] = _id;
    }

    return map;
  }

  @override
  String toString() {
    return 'Specialty{hashCode: $hashCode, id: $_id, name: $name}';
  }

  bool isEqualsSpecialties(Specialty other) {
    return identical(this, other)
        || runtimeType == other.runtimeType
            && _id == other.id
            && name == other.name;
  }
}
