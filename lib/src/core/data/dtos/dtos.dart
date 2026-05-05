abstract class Dtos {
  static const int idForCreating = -1;

  Dtos();

  Dtos.fromMap(Map<String, dynamic> map);

  Map<String, dynamic> toMap();
}
