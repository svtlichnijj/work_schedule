part of 'services_list_bloc.dart';

@immutable
sealed class ServicesListEvent {
  const ServicesListEvent();
}

final class ServicesListStarted implements ServicesListEvent {
  final String? nameLike;

  const ServicesListStarted({required this.nameLike});
}

final class ServicesListGot implements ServicesListEvent {
  final String? nameLike;

  const ServicesListGot({required this.nameLike});
}

class ServicesListFilterNameChanged extends ServicesListEvent {
  final String serviceName;

  const ServicesListFilterNameChanged({required this.serviceName});
}

class ServicesListFilterSubmitted extends ServicesListEvent {
  final String serviceName;

  const ServicesListFilterSubmitted({required this.serviceName});
}
