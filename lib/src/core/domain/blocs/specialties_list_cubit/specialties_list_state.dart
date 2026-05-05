part of 'specialties_list_cubit.dart';

@immutable
abstract class SpecialtiesListState {
  final bool includeDeleted;

  const SpecialtiesListState({required this.includeDeleted});
}

class SpecialtiesListInitial extends SpecialtiesListState {
  const SpecialtiesListInitial({required super.includeDeleted});
}

class SpecialtiesListLoading extends SpecialtiesListState {
  const SpecialtiesListLoading({required super.includeDeleted});
}

class SpecialtiesListLoaded extends SpecialtiesListState with EquatableMixin {
  final List<Specialty> specialties;

  const SpecialtiesListLoaded(this.specialties, {required super.includeDeleted});

  @override
  List<Object?> get props => [specialties, includeDeleted];
}

class SpecialtiesListError extends SpecialtiesListState with EquatableMixin {
  final String message;

  const SpecialtiesListError(this.message, {required super.includeDeleted});

  @override
  List<Object?> get props => [message, includeDeleted];
}
