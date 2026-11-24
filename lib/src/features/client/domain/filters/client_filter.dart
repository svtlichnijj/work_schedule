import 'package:freezed_annotation/freezed_annotation.dart';

part 'client_filter.freezed.dart';

@freezed
sealed class ClientFilter with _$ClientFilter {
  const factory ClientFilter({@Default(true) bool onlyActive, @Default(false) bool withDeleted}) = _ClientFilter;
}
