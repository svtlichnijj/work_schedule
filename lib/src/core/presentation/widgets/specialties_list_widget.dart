import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/data/models/specialty.dart';
import 'package:work_schedule/src/core/data/repositories/specialty_repository.dart';
import 'package:work_schedule/src/core/domain/blocs/specialties_list_cubit/specialties_list_cubit.dart';
import 'package:work_schedule/src/core/domain/blocs/specialty_cubit/specialty_cubit.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/action_yes_no_index_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/dismissible_background_builder.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/edit_text_alert_dialog.dart';

class SpecialtiesListWidget extends StatefulWidget {
  const SpecialtiesListWidget({Key? key}) : super(key: key);

  @override
  State<SpecialtiesListWidget> createState() => _SpecialtiesListWidgetState();
}

class _SpecialtiesListWidgetState extends State<SpecialtiesListWidget> {
  SpecialtyRepository specialtyRepository = SpecialtyRepository();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SpecialtiesListCubit, SpecialtiesListState>(
      listener: (context, state) {
        if (state is SpecialtiesListError) {
          _showSnackBar(context, state.message);
        }
      },
      builder: (context, specialtyListState) {
        if (specialtyListState is SpecialtiesListInitial) {
          context.read<SpecialtiesListCubit>().startListening();
          return _getSpecialtyCardWidget(context, []);
        } else if (specialtyListState is SpecialtiesListLoading) {
          return loadingData();
        } else if (specialtyListState is SpecialtiesListLoaded) {
          return _getSpecialtyCardWidget(context, specialtyListState.specialties);
        } else {
          return _getSpecialtyCardWidget(context, []);
        }
      },
    );
  }

  Widget _getSpecialtyCardWidget(BuildContext context, List<Specialty> specialties) {
    return RefreshIndicator(
      onRefresh: () async {
        await context.read<SpecialtiesListCubit>().getSpecialtiesList(null);
      },
      strokeWidth: 3.0,
      child: _buildList(context, specialties),
    );
  }

  Widget loadingData() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          CircularProgressIndicator(),
          Text(
            'Loading...',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
          )
        ],
      ),
    );
  }

  Widget _buildList(BuildContext context, List<Specialty> specialties) {
    double detailsProgress = 0.0;

    return ListView.builder(
        itemCount: specialties.length,
        itemBuilder: (BuildContext context, int index) {
          Specialty specialty = specialties[index];
          return BlocConsumer<SpecialtyCubit, SpecialtyState>(listener: (context, state) {
            if (state is SpecialtyStateMessage) {
              _showSnackBar(context, state.message);
            }
          }, builder: (specialtyContext, specialtyState) {
            return Dismissible(
                key: ValueKey<Specialty>(specialty),
                onUpdate: (DismissUpdateDetails details) {
                  setState(() {
                    detailsProgress = details.progress;
                  });
                },
                background: DismissibleBackgroundBuilder(
                  detailsProgress: detailsProgress,
                  children: const <Widget>[
                    Icon(
                      Icons.delete,
                      color: Colors.white,
                    ),
                    Text(
                      'Delete',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                secondaryBackground: DismissibleBackgroundBuilder(
                  detailsProgress: detailsProgress,
                  direction: DismissDirection.endToStart,
                  children: const <Widget>[
                    Icon(
                      Icons.delete,
                      color: Colors.white,
                    ),
                    Text(
                      'Delete',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                confirmDismiss: (direction) async {
                  return await showDialog(
                      context: context,
                      builder: (_) {
                        return BlocProvider.value(
                            value: specialtyContext.read<SpecialtyCubit>(),
                            child: BlocBuilder<SpecialtyCubit, SpecialtyState>(builder: (context, state) {
                              return ActionYesNoIndexAlertDialog(
                                content: 'Are you sure you want to delete specialty ${specialty.name}?',
                                trueText: 'Delete',
                                callback: (bool isApprove) async {
                                  if (isApprove) {
                                    await context.read<SpecialtyCubit>().deleteSpecialty(specialty.id);
                                  }
                                },
                                processing: specialtyState is SpecialtyDeleteInProgress,
                              );
                            }));
                      });
                },
                child: Card(
                    child: ListTile(
                        leading: Text(specialty.id.toString()),
                        title: Text(
                          specialty.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        trailing: const Icon(
                          Icons.drive_file_rename_outline,
                        ),
                        onTap: () {
                          showDialog<String>(
                            context: context,
                            builder: (_) {
                              return BlocProvider.value(
                                  value: specialtyContext.read<SpecialtyCubit>(),
                                  child: BlocBuilder<SpecialtyCubit, SpecialtyState>(builder: (context, state) {
                                    return EditTextAlertDialog(
                                      title: 'Rename specialty',
                                      label: 'Specialty',
                                      textIn: specialty.name,
                                      submitText: 'Edit',
                                      callback: (text) async {
                                        if (specialty.name != text) {
                                          specialty.name = text;
                                          await context.read<SpecialtyCubit>().updateSpecialty(specialty);

                                          if (context.mounted && state is SpecialtyUpdateSuccess) {
                                            Navigator.pop(context);
                                          }
                                        }
                                      },
                                      autoClose: false,
                                      processing: state is SpecialtyUpdateInProgress,
                                    );
                                  }));
                            },
                          );
                        })));
          });
        });
  }

  void _showSnackBar(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(text),
      duration: const Duration(seconds: 5),
    ));
  }
}
