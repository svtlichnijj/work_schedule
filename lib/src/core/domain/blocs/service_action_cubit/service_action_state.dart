part of 'service_action_cubit.dart';

sealed class ServiceActionState extends Equatable {
  const ServiceActionState();
}

final class ServiceActionInitial extends ServiceActionState {
  @override
  List<Object> get props => [];
}

class ServiceActionInProgress extends ServiceActionState {
  @override
  List<Object?> get props => [];
}

class ServiceDeleteSuccess extends ServiceActionState {
  final int serviceId;

  const ServiceDeleteSuccess(this.serviceId);

  @override
  List<Object?> get props => [serviceId];
}

class ServiceDeleteFailure extends ServiceActionState {
  final int serviceId;
  final String message;

  const ServiceDeleteFailure(this.serviceId, this.message);

  @override
  List<Object?> get props => [serviceId, message];
}

class ServiceRestoreSuccess extends ServiceActionState {
  final int serviceId;

  const ServiceRestoreSuccess(this.serviceId);

  @override
  List<Object?> get props => [serviceId];
}

class ServiceRestoreFailure extends ServiceActionState {
  final int serviceId;
  final String message;

  const ServiceRestoreFailure(this.serviceId, this.message);

  @override
  List<Object?> get props => [serviceId, message];
}
