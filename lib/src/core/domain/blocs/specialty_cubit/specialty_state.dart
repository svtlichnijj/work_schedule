part of 'specialty_cubit.dart';

@immutable
abstract class SpecialtyState {
  const SpecialtyState();
}

class SpecialtyStateMessage extends SpecialtyState with EquatableMixin {
  final String message;

  const SpecialtyStateMessage({required this.message});

  @override
  List<Object?> get props => [message];
}

class SpecialtyInitial extends SpecialtyState {}

class SpecialtyCreateInProgress extends SpecialtyState {}

class SpecialtyCreateSuccess extends SpecialtyState with EquatableMixin {
  final int specialtyId;

  const SpecialtyCreateSuccess({required this.specialtyId});

  @override
  List<Object?> get props => [specialtyId];
}

class SpecialtyCreateFailure extends SpecialtyStateMessage {
  const SpecialtyCreateFailure({required super.message});
}

class SpecialtyLoadInProgress extends SpecialtyState {}

class SpecialtyLoadSuccess extends SpecialtyState with EquatableMixin {
  final Specialty specialty;

  const SpecialtyLoadSuccess({required this.specialty});

  @override
  List<Object?> get props => [specialty];
}

class SpecialtyLoadFailure extends SpecialtyStateMessage {
  const SpecialtyLoadFailure({required super.message});
}

class SpecialtyUpdateInProgress extends SpecialtyState {}

class SpecialtyUpdateSuccess extends SpecialtyState {
  final Specialty specialty;

  const SpecialtyUpdateSuccess({required this.specialty});
}

class SpecialtyUpdateFailure extends SpecialtyStateMessage {
  const SpecialtyUpdateFailure({required super.message});
}

class SpecialtyDeleteInProgress extends SpecialtyState {}

class SpecialtyDeleteSuccess extends SpecialtyState {}

class SpecialtyDeleteFailure extends SpecialtyStateMessage {
  const SpecialtyDeleteFailure({required super.message});
}

class SpecialtyRestoreInProgress extends SpecialtyState {
  const SpecialtyRestoreInProgress();
}

class SpecialtyRestoreSuccess extends SpecialtyStateMessage {
  const SpecialtyRestoreSuccess(String message) : super(message: message);
}

class SpecialtyRestoreFailure extends SpecialtyStateMessage {
  const SpecialtyRestoreFailure(String message) : super(message: message);
}
