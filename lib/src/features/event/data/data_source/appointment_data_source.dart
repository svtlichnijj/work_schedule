import 'package:work_schedule/src/features/event/data/dtos/appointment_dto.dart';

abstract class AppointmentDataSource {
  Future<List<AppointmentDto>> fetchInRange({
    required int fromMs,
    required int toMs,
    int? employeeId,
    int? clientId,
    int? roomId,
    bool includeCancelled = false,
    bool withDeleted = false,
  });
  Future<AppointmentDto> fetchById(int id);
  Future<int> insert(AppointmentDto dto);
  Future<void> update(AppointmentDto dto);
  Future<void> softDelete(int id);
  Future<void> restore(int id);
  Future<void> delete(int id);
}
