import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/data/models/specialty.dart';
import 'package:work_schedule/src/core/domain/blocs/specialties_list_cubit/specialties_list_cubit.dart';
import 'package:work_schedule/src/core/domain/blocs/specialty_cubit/specialty_cubit.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/edit_text_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/specialties_list_widget.dart';

class SpecialtiesListTab extends StatefulWidget {
  const SpecialtiesListTab({Key? key}) : super(key: key);

  @override
  State<SpecialtiesListTab> createState() => _SpecialtiesListTabState();
}

class _SpecialtiesListTabState extends State<SpecialtiesListTab> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SpecialtiesListCubit>(
          create: (context) => SpecialtiesListCubit(),
        ),
        BlocProvider<SpecialtyCubit>(
          create: (context) => SpecialtyCubit(),
        ),
      ],
      child: Scaffold(
        body: const SpecialtiesListWidget(),
        floatingActionButton: BlocConsumer<SpecialtyCubit, SpecialtyState>(
          listener: (context, state) {
            if (state is SpecialtyStateMessage) {
              _showSnackBar(context, state.message);
            } else if (state is SpecialtyCreateSuccess) {
              _showSnackBar(context, 'Created specialty with id #${state.specialtyId.toString()}');
            }
          },
          builder: (specialtyContext, specialtyState) {
            return FloatingActionButton(
              child: const Icon(Icons.add),
              onPressed: () {
                showDialog<String>(
                  context: context,
                  builder: (_) {
                    return BlocProvider.value(
                      value: specialtyContext.read<SpecialtyCubit>(),
                      child: BlocBuilder<SpecialtyCubit, SpecialtyState>(
                        builder: (context, state) {
                          return EditTextAlertDialog(
                            title: 'Create specialty',
                            label: 'Specialty',
                            submitText: 'Create',
                            callback: (text) => _insertSpecialty(context, text),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }

  void _insertSpecialty(BuildContext context, String specialtyName) {
    if (specialtyName != '') {
      context.read<SpecialtyCubit>().createSpecialty(Specialty(name: specialtyName));
    }
  }

  void _showSnackBar(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(text),
      duration: const Duration(seconds: 5),
    ));
  }
}
