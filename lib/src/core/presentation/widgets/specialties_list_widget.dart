import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:work_schedule/src/core/domain/blocs/specialties_list_cubit/specialties_list_cubit.dart';
import 'package:work_schedule/src/core/domain/blocs/specialty_cubit/specialty_cubit.dart';
import 'package:work_schedule/src/core/domain/entities/specialty.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/action_yes_no_index_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/delete_or_restore_action.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/deleted_at_list_label.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/dismissible_background_builder.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/edit_text_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/filter_header.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/loading_data.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/show_snack_bar.dart';

class SpecialtiesListWidget extends StatefulWidget {
  const SpecialtiesListWidget({super.key});

  @override
  State<SpecialtiesListWidget> createState() => _SpecialtiesListWidgetState();
}

class _SpecialtiesListWidgetState extends State<SpecialtiesListWidget> {
  double _swipeProgress = 0.0;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SpecialtiesListCubit, SpecialtiesListState>(
      listener: (context, state) {
        if (state is SpecialtiesListError) {
          showSnackBar(context, state.message);
        }
      },
      builder: (context, specialtiesListState) {
        if (specialtiesListState is SpecialtiesListInitial) {
          context.read<SpecialtiesListCubit>().startListening();
          return _getSpecialtyCardWidget(context);
        } else if (specialtiesListState is SpecialtiesListLoading) {
          return loadingData();
        } else if (specialtiesListState is SpecialtiesListLoaded) {
          return _getSpecialtyCardWidget(context, specialties: specialtiesListState.specialties);
        } else {
          return _getSpecialtyCardWidget(context);
        }
      },
    );
  }

  Widget _getSpecialtyCardWidget(BuildContext context, {List<Specialty> specialties = const []}) {
    return RefreshIndicator(
      onRefresh: () async => await context.read<SpecialtiesListCubit>().getSpecialtiesList(null, null),
      strokeWidth: 3.0,
      child: _buildList(context, specialties),
    );
  }

  Widget _buildList(BuildContext context, List<Specialty> specialties) {
    return ListView.builder(
      itemCount: specialties.length + 1,
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return FilterHeader(
            includeDeleted: context.read<SpecialtiesListCubit>().state.includeDeleted,
            toggleIncludeDeleted: (_) => context.read<SpecialtiesListCubit>().toggleIncludeDeleted(),
          );
        }
        Specialty specialty = specialties[index - 1];
        return BlocBuilder<SpecialtyCubit, SpecialtyState>(
          builder: (specialtyContext, specialtyState) {
            return Dismissible(
              key: ValueKey<Specialty>(specialty),
              direction: DismissDirection.endToStart,
              onUpdate: (DismissUpdateDetails details) => setState(() => _swipeProgress = details.progress),
              background: DismissibleBackgroundBuilder(
                swipeProgress: _swipeProgress,
                color: specialty.isDeleted ? Colors.orange : Colors.red,
                direction: DismissDirection.endToStart,
                contentColumn: DeleteOrRestoreAction.dismissible(isDeleted: specialty.isDeleted),
              ),
              confirmDismiss: (direction) async => await showDialog(
                context: context,
                builder: (_) => BlocProvider.value(
                  value: specialtyContext.read<SpecialtyCubit>(),
                  child: BlocBuilder<SpecialtyCubit, SpecialtyState>(
                    builder: (context, state) => specialty.isDeleted
                        ? _yesNoRestoreDialog(context, specialty)
                        : _yesNoDeleteDialog(context, specialty),
                  ),
                ),
              ),
              child: Card(
                child: ListTile(
                  leading: Text(specialty.id.toString()),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(specialty.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      if (specialty.isDeleted) DeletedAtListLabel(deletedAt: specialty.deletedAt),
                    ],
                  ),
                  trailing: const Icon(Icons.drive_file_rename_outline),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) {
                        return BlocProvider.value(
                          value: specialtyContext.read<SpecialtyCubit>(),
                          child: BlocConsumer<SpecialtyCubit, SpecialtyState>(
                            listener: (context, state) {
                              if (state is SpecialtyUpdateSuccess) {
                                Navigator.pop(context);
                              }
                            },
                            builder: (context, state) {
                              return EditTextAlertDialog(
                                title: 'Rename specialty',
                                label: 'Specialty',
                                textIn: specialty.name,
                                submitText: 'Edit',
                                callback: (text) async {
                                  if (specialty.name != text) {
                                    final renamed = specialty.copyWith(name: text);
                                    await context.read<SpecialtyCubit>().updateSpecialty(renamed);
                                  }
                                },
                                autoClose: false,
                                processing: state is SpecialtyUpdateInProgress,
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _yesNoDeleteDialog(BuildContext context, Specialty specialty) {
    return ActionYesNoIndexAlertDialog(
      title: 'Delete specialty',
      content: 'Are you sure you want to delete specialty "${specialty.name}" ?',
      trueText: 'Delete',
      callback: (bool isApprove) async {
        if (isApprove) {
          await context.read<SpecialtyCubit>().softDeleteSpecialty(specialty.id as int);
        }
      },
      processing: context.read<SpecialtyCubit>().state is SpecialtyDeleteInProgress,
    );
  }

  Widget _yesNoRestoreDialog(BuildContext context, Specialty specialty) {
    return ActionYesNoIndexAlertDialog(
      title: 'Restore specialty',
      content: 'Are you sure you want to restore specialty "${specialty.name}" ?',
      trueText: 'Restore',
      callback: (bool isApprove) async {
        if (isApprove) {
          await context.read<SpecialtyCubit>().restoreSpecialty(specialty.id as int);
        }
      },
      processing: context.read<SpecialtyCubit>().state is SpecialtyRestoreInProgress,
    );
  }
}
