import 'package:work_schedule/src/core/domain/validation/validation_exception.dart';
import 'package:work_schedule/src/features/event/domain/entities/appointment.dart';
import 'package:work_schedule/src/features/event/domain/repositories/appointment_repository.dart';
import 'package:work_schedule/src/features/event/domain/rules/appointment_rule.dart';
import 'package:work_schedule/src/features/event/domain/validation/appointment_validator.dart';

class SaveAppointment {
  final AppointmentRepository _repository;
  final List<AppointmentRule> _rules;

  const SaveAppointment(this._repository, this._rules);

  Future<int> call(Appointment a) async {
    final invalid = AppointmentValidator.validate(a);

    if (invalid.isNotEmpty) {
      throw ValidationException(invalid);
    }

    if (a.blocksSlot) {
      final found = await _repository.find(range: (from: a.start, to: a.end));
      final others = found.where((e) => e.id != a.id && e.blocksSlot).toList();

      final errors = [for (final rule in _rules) ?rule.check(a, others)];

      if (errors.isNotEmpty) {
        throw ValidationException(errors);
      }
    }

    if (a.isNew) {
      return _repository.create(a);
    }

    await _repository.update(a);

    return a.id;
  }
}
