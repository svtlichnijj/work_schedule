part of 'service_bloc.dart';

@immutable
abstract class ServiceState {
  const ServiceState();
}

class ServiceFinishedSuccessState extends ServiceState {
  final Service service;

  const ServiceFinishedSuccessState({required this.service});

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other is ServiceFinishedSuccessState && other.service == service);
  }

  @override
  int get hashCode => service.hashCode;
}

enum ServiceMessageType { primary, success, info, warning, error }

class _ServiceMessageState extends ServiceState {
  final String message;
  final ServiceMessageType type;

  const _ServiceMessageState({required this.message, this.type = ServiceMessageType.primary});

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other is _ServiceMessageState && other.message == message && other.type == type);
  }

  @override
  int get hashCode => Object.hashAll([message, type]);
}

class ServiceMessageErrorState extends _ServiceMessageState {
  final dynamic error;

  const ServiceMessageErrorState({required super.message, required this.error, super.type = ServiceMessageType.error});

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServiceMessageErrorState && other.message == message && other.error == error && other.type == type);
  }

  @override
  int get hashCode => Object.hashAll([message, error, type]);
}

class ServiceInitial extends ServiceState {}

class ServiceCreateInProgress extends ServiceState {}

class ServiceCreateSuccess extends ServiceFinishedSuccessState {
  const ServiceCreateSuccess({required super.service});
}

class ServiceCreateMessage extends _ServiceMessageState {
  const ServiceCreateMessage({required super.message});
}

class ServiceCreateFailure extends ServiceMessageErrorState {
  const ServiceCreateFailure({required super.message, required super.error});
}

class ServiceLoadInProgress extends ServiceState {}

class ServiceLoadSuccess extends ServiceFinishedSuccessState {
  const ServiceLoadSuccess({required super.service});
}

class ServiceLoadFailure extends _ServiceMessageState {
  const ServiceLoadFailure({required super.message, super.type = ServiceMessageType.error});
}

class ServiceUpdateInProgress extends ServiceState {}

class ServiceUpdateSuccess extends ServiceFinishedSuccessState {
  const ServiceUpdateSuccess({required super.service});
}

class ServiceUpdateMessage extends _ServiceMessageState {
  const ServiceUpdateMessage({required super.message});
}

class ServiceUpdateFailure extends ServiceMessageErrorState {
  const ServiceUpdateFailure({required super.message, required super.error});
}

class ServiceDeleteInProgress extends ServiceState {}

class ServiceDeleteSuccess extends ServiceState {
  final int serviceId;

  const ServiceDeleteSuccess({required this.serviceId});
}

class ServiceDeleteFailure extends ServiceMessageErrorState {
  final int serviceId;

  const ServiceDeleteFailure({
    required this.serviceId,
    required super.message,
    required super.error,
    super.type = ServiceMessageType.error,
  });
}

class ServiceUndeleteInProgress extends ServiceState {}

class ServiceUndeleteSuccess extends ServiceState {
  final int serviceId;

  const ServiceUndeleteSuccess({required this.serviceId});
}

class ServiceUndeleteFailure extends ServiceMessageErrorState {
  final int serviceId;

  const ServiceUndeleteFailure({
    required this.serviceId,
    required super.message,
    required super.error,
    super.type = ServiceMessageType.error,
  });
}

enum ServiceCheckStatus { editing, submitting, failed, checked }

class ServiceCheckState extends ServiceState {
  final String serviceName;
  final bool isCheckingServiceName;
  final ServiceCheckStatus status;
  final String errorText;

  const ServiceCheckState({
    required this.serviceName,
    required this.isCheckingServiceName,
    required this.status,
    required this.errorText,
  });

  bool get canSubmit {
    return serviceName.isNotEmpty && serviceName.length > 2 && !isCheckingServiceName && errorText == '';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServiceCheckState &&
            other.serviceName == serviceName &&
            other.isCheckingServiceName == isCheckingServiceName &&
            other.status == status &&
            other.errorText == errorText);
  }

  @override
  int get hashCode => Object.hashAll([serviceName, isCheckingServiceName, status, errorText]);
}
