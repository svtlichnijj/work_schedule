part of 'service_form_bloc.dart';

@immutable
sealed class ServiceFormEvent {
  const ServiceFormEvent();
}

class ServiceNameChanged extends ServiceFormEvent {
  final String serviceName;

  const ServiceNameChanged(this.serviceName);
}

class ServiceDurationChanged extends ServiceFormEvent {
  final Duration duration;

  const ServiceDurationChanged(this.duration);
}

class ServiceFormSubmitted extends ServiceFormEvent {
  const ServiceFormSubmitted();
}
