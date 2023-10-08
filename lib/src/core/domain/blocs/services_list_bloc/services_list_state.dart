part of 'services_list_bloc.dart';

@immutable
abstract class ServicesListState {
  const ServicesListState();
}

class ServicesListInitial extends ServicesListState {
  const ServicesListInitial();
}

class ServicesListLoading extends ServicesListState {
  const ServicesListLoading();
}

class ServicesListLoaded extends ServicesListState {
  final List<Service> services;

  const ServicesListLoaded(this.services);

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other is ServicesListLoaded && other.services == services);
  }

  @override
  int get hashCode => services.hashCode;
}

class ServicesListError extends ServicesListState {
  final String message;

  const ServicesListError(this.message);

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other is ServicesListError && other.message == message);
  }

  @override
  int get hashCode => message.hashCode;
}

enum ServicesListFilterStatus { editing, submitting, failed, filtered }

class ServicesListFilterState extends ServicesListState {
  final String serviceName;
  final List<Service> services;

  final bool isCheckingServiceName;
  final ServicesListFilterStatus status;
  final String errorText;

  const ServicesListFilterState({
    required this.serviceName,
    required this.services,
    required this.isCheckingServiceName,
    required this.status,
    required this.errorText,
  });

  const ServicesListFilterState.initial()
      : this(
          serviceName: '',
          services: const [],
          isCheckingServiceName: false,
          status: ServicesListFilterStatus.editing,
          errorText: '',
        );

  bool get isBusy {
    return isCheckingServiceName || status == ServicesListFilterStatus.submitting;
  }

  bool get canSubmit {
    return serviceName.isNotEmpty && serviceName.length > 2 && !isBusy && errorText == '';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is ServicesListFilterState &&
            other.serviceName == serviceName &&
            other.isCheckingServiceName == isCheckingServiceName &&
            other.status == status &&
            other.errorText == errorText);
  }

  @override
  int get hashCode => Object.hashAll([serviceName, isCheckingServiceName, status, errorText]);
}
