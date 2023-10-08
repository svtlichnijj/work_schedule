part of 'service_bloc.dart';

@immutable
sealed class ServiceEvent {
  const ServiceEvent();
}

class ServiceStarted extends ServiceEvent {
  const ServiceStarted();
}

class ServiceCreated extends ServiceEvent {
  final Service service;

  const ServiceCreated(this.service);
}

class ServiceUpdated extends ServiceEvent {
  final Service service;

  const ServiceUpdated(this.service);
}

class ServiceDeleted extends ServiceEvent {
  final int serviceId;

  const ServiceDeleted(this.serviceId);
}

class ServiceUndeleted extends ServiceEvent {
  final int serviceId;

  const ServiceUndeleted(this.serviceId);
}

class ServiceNameChanged extends ServiceEvent {
  final String serviceName;

  const ServiceNameChanged(this.serviceName);
}
