import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:work_schedule/src/core/domain/blocs/employee_cubit/employee_change_cubit.dart';
import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/domain/entities/specialty.dart';
import 'package:work_schedule/src/core/domain/repositories/employee_repository.dart';
import 'package:work_schedule/src/core/domain/repositories/specialty_repository.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/action_yes_no_index_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/show_snack_bar.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/timer_snack_bar.dart';

class EmployeeAddWidget extends StatelessWidget {
  final Employee employee;

  const EmployeeAddWidget({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<EmployeeChangeCubit>(
      create: (context) => EmployeeChangeCubit(
        initialEmployee: employee,
        employeeRepository: RepositoryProvider.of<EmployeeRepository>(context),
        specialtyRepository: context.read<SpecialtyRepository>(),
      ),
      child: BlocConsumer<EmployeeChangeCubit, EmployeeChangeState>(
        listener: (contextListener, state) {
          if (state.message.isNotEmpty && state.status != EmployeeFormStatus.failure) {
            showSnackBar(contextListener, state.message);
          }
          if (state.status == EmployeeFormStatus.success) {
            ScaffoldMessenger.of(context).removeCurrentSnackBar();
            Navigator.pop(context, true);
          } else if (state.status == EmployeeFormStatus.failure) {
            ScaffoldMessenger.of(context).removeCurrentSnackBar();
            timerSnackBar(
              context: context,
              contentText: '${state.message}\nRetry',
              second: 7,
              action: () => context.read<EmployeeChangeCubit>().submitEmployee(),
            );
          }
        },
        builder: (context, employeeState) {
          if (employeeState.status == EmployeeFormStatus.loading) {
            return const Center(child: CircularProgressIndicator(backgroundColor: Colors.blueAccent));
          } else {
            return _getEmployeeForm(context);
          }
        },
      ),
    );
  }

  Widget _getEmployeeForm(BuildContext context) {
    return BlocBuilder<EmployeeChangeCubit, EmployeeChangeState>(
      builder: (context, state) {
        return Form(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) return;
            bool? shouldPop = state.employee.isEqualsEmployees(employee);

            if (!shouldPop) {
              shouldPop = await showDialog<bool>(
                context: context,
                builder: (context) {
                  String dialogTitle = 'creation';
                  String dialogContext = 'the continuation of the creation of the Employee';

                  if (!state.employee.isNew) {
                    dialogTitle = 'editing';
                    dialogContext = 'continuing to edit ${state.employee.name} (${state.employee.specialty.name})';
                  }

                  return ActionYesNoIndexAlertDialog(
                    title: 'Cancel $dialogTitle',
                    content: 'Are you sure you want to cancel $dialogContext ?',
                    falseText: 'Stay',
                    trueText: 'Leave',
                    callback: (isApprove) => {},
                  );
                },
              );
            }

            if (shouldPop != null && shouldPop && context.mounted) {
              Navigator.of(context).pop(result);
            }
          },
          child: Column(
            children: <Widget>[
              Expanded(
                child: ListView(children: [_employeeNameField(context, state), _specialtiesDropdown(context, state)]),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 45.0),
                child: state.status == EmployeeFormStatus.submitting
                    ? const ElevatedButton(
                        onPressed: null,
                        child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white)),
                      )
                    : ElevatedButton(
                        onPressed: () => context.read<EmployeeChangeCubit>().submitEmployee(),
                        child: Text(
                          context.read<EmployeeChangeCubit>().state.employee.isNew ? 'Add employee' : 'Edit employee',
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _employeeNameField(BuildContext context, EmployeeChangeState state) {
    return TextFormField(
      initialValue: state.employee.name,
      decoration: InputDecoration(label: const Text('Name'), errorText: state.nameError),
      onChanged: (String value) {
        context.read<EmployeeChangeCubit>().nameChanged(value);
      },
    );
  }

  Widget _specialtiesDropdown(BuildContext context, EmployeeChangeState state) {
    return DropdownButtonFormField(
      initialValue: state.employee.specialty.isEmpty ? null : state.employee.specialty.id,
      items: _specialtiesDropdownList(context),
      decoration: InputDecoration(label: const Text('Specialty'), errorText: state.specialtyError),
      hint: const Text('Select a specialty'),
      onChanged: (int? value) => context.read<EmployeeChangeCubit>().specialtyChanged(value),
    );
  }

  List<DropdownMenuItem<int>>? _specialtiesDropdownList(BuildContext context) {
    final currentState = context.read<EmployeeChangeCubit>().state;

    if ([EmployeeFormStatus.initial, EmployeeFormStatus.loading].contains(currentState.status)) {
      return null;
    }

    return context.read<EmployeeChangeCubit>().specialties.map<DropdownMenuItem<int>>((Specialty specialty) {
      TextStyle? textStyle;

      if (specialty.isDeleted) {
        textStyle = const TextStyle(color: Colors.grey, decoration: TextDecoration.lineThrough);
      }

      return DropdownMenuItem<int>(
        value: specialty.id,
        enabled: !specialty.isDeleted || specialty.id == currentState.employee.specialty.id,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(child: Text(specialty.name, style: textStyle)),
            if (specialty.isDeleted) const Icon(Icons.archive_outlined, color: Colors.grey, size: 18),
          ],
        ),
      );
    }).toList();
  }
}
