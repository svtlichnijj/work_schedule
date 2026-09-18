import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/data/factory/data_source_factory.dart';
import 'package:work_schedule/src/core/domain/blocs/specialties_list_cubit/specialties_list_cubit.dart';
import 'package:work_schedule/src/core/domain/blocs/specialty_cubit/specialty_cubit.dart';
import 'package:work_schedule/src/core/domain/entities/specialty.dart';
import 'package:work_schedule/src/core/domain/repositories/specialty_repository.dart';
import 'package:work_schedule/src/core/presentation/navigation/data_layer_scope.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/edit_text_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/show_snack_bar.dart';
import 'package:work_schedule/src/core/presentation/widgets/specialties_list_widget.dart';

class SpecialtiesListTab extends StatefulWidget {
  const SpecialtiesListTab({super.key});

  @override
  State<SpecialtiesListTab> createState() => _SpecialtiesListTabState();
}

class _SpecialtiesListTabState extends State<SpecialtiesListTab> {
  late final SpecialtyRepository _specialtyRepository;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final dataLayer = DataLayerScope.of(context);
    final factory = DataSourceFactory(dataLayer);
    _specialtyRepository = factory.createSpecialtyRepository();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SpecialtiesListCubit>(
          create: (context) => SpecialtiesListCubit(_specialtyRepository),
        ),
        BlocProvider<SpecialtyCubit>(
          create: (context) => SpecialtyCubit(_specialtyRepository),
        ),
      ],
      child: Scaffold(
        body: const SpecialtiesListWidget(),
        floatingActionButton: BlocConsumer<SpecialtyCubit, SpecialtyState>(
          listener: (context, state) {
            if (state is SpecialtyStateMessage) {
              showSnackBar(context, state.message);
            } else if (state is SpecialtyCreateSuccess) {
              showSnackBar(context, 'Created specialty with id #${state.specialtyId.toString()}');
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
                            callback: (text) {
                              if (text.isNotEmpty) {
                                context.read<SpecialtyCubit>().createSpecialty(Specialty(name: text));
                              }
                            },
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
}
