part of 'specialties_list_cubit.dart';

@immutable
abstract class SpecialtiesListState {
  const SpecialtiesListState();
}

class SpecialtiesListInitial extends SpecialtiesListState {
  const SpecialtiesListInitial();
}

class SpecialtiesListLoading extends SpecialtiesListState {
  const SpecialtiesListLoading();
}

class SpecialtiesListLoaded extends SpecialtiesListState {
  final List<Specialty> specialties;

  const SpecialtiesListLoaded(this.specialties);

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other is SpecialtiesListLoaded && other.specialties == specialties);
  }

  @override
  int get hashCode => specialties.hashCode;
}

class SpecialtiesListError extends SpecialtiesListState {
  final String message;

  const SpecialtiesListError(this.message);

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other is SpecialtiesListError && other.message == message);
  }

  @override
  int get hashCode => message.hashCode;
}
