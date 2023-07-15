part of 'specialty_cubit.dart';

@immutable
abstract class SpecialtyState {
  const SpecialtyState();
}

class SpecialtyStateMessage extends SpecialtyState {
  final String message;

  const SpecialtyStateMessage({required this.message});

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other is SpecialtyStateMessage && other.message == message);
  }

  @override
  int get hashCode => message.hashCode;
}

class SpecialtyInitial extends SpecialtyState {}

class SpecialtyCreateInProgress extends SpecialtyState {}

class SpecialtyCreateSuccess extends SpecialtyState {
  final int specialtyId;

  const SpecialtyCreateSuccess({required this.specialtyId});

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other is SpecialtyCreateSuccess && other.specialtyId == specialtyId);
  }

  @override
  int get hashCode => specialtyId.hashCode;
}

class SpecialtyCreateFailure extends SpecialtyStateMessage {
  const SpecialtyCreateFailure({required super.message});
}

class SpecialtyLoadInProgress extends SpecialtyState {}

class SpecialtyLoadSuccess extends SpecialtyState {
  final Specialty specialty;

  const SpecialtyLoadSuccess({required this.specialty});

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other is SpecialtyLoadSuccess && other.specialty == specialty);
  }

  @override
  int get hashCode => specialty.hashCode;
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
