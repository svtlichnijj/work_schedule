import 'package:work_schedule/src/core/domain/validation/validation_exception.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/repositories/appointment_repository.dart';
import 'package:work_schedule/src/features/event/domain/services/overlap_checker.dart';
import 'package:work_schedule/src/features/event/domain/validation/appointment_validator.dart';

class SaveAppointment {
  final AppointmentRepository _repository;
  final OverlapChecker _checker;

  const SaveAppointment(this._repository, [this._checker = const OverlapChecker()]);

  Future<int> call(Appointment a) async {
    final invalid = AppointmentValidator.validate(a);
    if (invalid.isNotEmpty) throw ValidationException(invalid);

    if (a.blocksSlot) {
      final existing = await _repository.find(range: (from: a.start, to: a.end));
      final errors = [
        if (_checker.byEmployee(a, existing).isNotEmpty) AppointmentValidator.employeeBusy,
        if (_checker.byRoom(a, existing).isNotEmpty) AppointmentValidator.roomBusy,
        if (_checker.byClient(a, existing).isNotEmpty) AppointmentValidator.clientBusy,
      ];
      if (errors.isNotEmpty) throw ValidationException(errors);
    }

    if (a.isNew) {
      return _repository.create(a);
    }

    await _repository.update(a);
    return a.id;
  }
}
