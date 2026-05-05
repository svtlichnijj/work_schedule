part of 'service_form_bloc.dart';

enum ServiceFormStatus { editing, validating, submitting, success, failure }

@immutable
class ServiceFormState extends Equatable {
  final Service service;
  final Service initialService;
  final bool isAddingService;
  final ServiceFormStatus status;
  final String message;
  final String? errorText;

  const ServiceFormState({
    required this.service,
    required this.initialService,
    this.isAddingService = true,
    this.status = ServiceFormStatus.editing,
    this.message = '',
    this.errorText,
  });

  factory ServiceFormState.initial(Service? initialService) {
    final service = initialService ?? const Service(name: '', duration: Duration());
    return ServiceFormState(
      service: service,
      initialService: service.copyWith(),
      isAddingService: initialService == null,
    );
  }

  ServiceFormState copyWith({
    Service? service,
    ServiceFormStatus? status,
    String? message,
    String? errorText,
  }) {
    return ServiceFormState(
      service: service ?? this.service,
      initialService: initialService,
      isAddingService: isAddingService,
      status: status ?? this.status,
      message: message ?? '',
      errorText: errorText,
    );
  }

  @override
  List<Object?> get props => [service, isAddingService, status, message, errorText];
}
