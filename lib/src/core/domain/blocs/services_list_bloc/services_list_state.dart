part of 'services_list_bloc.dart';

@immutable
abstract class ServicesListState with EquatableMixin {
  final bool includeDeleted;

  const ServicesListState({required this.includeDeleted});

  @override
  List<Object?> get props => [includeDeleted];
}

class ServicesListInitial extends ServicesListState {
  const ServicesListInitial({required super.includeDeleted});
}

class ServicesListLoading extends ServicesListState {
  const ServicesListLoading({required super.includeDeleted});
}

class ServicesListLoaded extends ServicesListState {
  final List<Service> services;

  const ServicesListLoaded(this.services, {required super.includeDeleted});

  @override
  List<Object?> get props => [services, includeDeleted];
}

class ServicesListError extends ServicesListState {
  final String message;

  const ServicesListError(this.message, {required super.includeDeleted});

  @override
  List<Object?> get props => [message, includeDeleted];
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
    required super.includeDeleted,
    required this.isCheckingServiceName,
    required this.status,
    required this.errorText,
  });

  const ServicesListFilterState.initial()
      : this(
          serviceName: '',
          services: const [],
          includeDeleted: false,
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
  List<Object?> get props => [serviceName, services, includeDeleted, isCheckingServiceName, status, errorText];
}
