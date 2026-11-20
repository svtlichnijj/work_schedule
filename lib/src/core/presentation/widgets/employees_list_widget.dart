import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:work_schedule/src/core/domain/blocs/employee_details_cubit/employee_details_cubit.dart';
import 'package:work_schedule/src/core/domain/blocs/employees_list_bloc/employees_list_bloc.dart';
import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/domain/repositories/employee_repository.dart';
import 'package:work_schedule/src/core/domain/repositories/specialty_repository.dart';
import 'package:work_schedule/src/core/presentation/pages/employee_add_page.dart';
import 'package:work_schedule/src/core/presentation/pages/employee_page.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/action_yes_no_index_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/delete_or_restore_action.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/deleted_at_list_label.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/dismissible_background_builder.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/filter_header.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/loading_data.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/show_snack_bar.dart';

class EmployeesListWidget extends StatefulWidget {
  const EmployeesListWidget({super.key});

  @override
  State<EmployeesListWidget> createState() => _EmployeesListWidgetState();
}

class _EmployeesListWidgetState extends State<EmployeesListWidget> {
  double _swipeProgress = 0.0;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EmployeesListBloc, EmployeesListState>(
      listener: (context, state) {
        state.maybeWhen(
          failure: (message, includeDeleted, nameLike) => showSnackBar(context, message),
          orElse: () => const Center(child: Text('Listener orElse')),
        );
      },
      builder: (context, state) {
        return state.when(
          initial: (_, nameLike) => loadingData(),
          loading: (_, nameLike) => loadingData(),
          loaded: (List<Employee> employees, bool includeDeleted, String? nameLike) =>
              _getEmployeeCardWidget(employees, includeDeleted, nameLike),
          failure: (String message, bool includeDeleted, String? nameLike) =>
              Center(child: Text('$message from state.when ')),
        );
      },
    );
  }

  Widget _getEmployeeCardWidget(List<Employee> employees, bool includeDeleted, String? nameLike) {
    return RefreshIndicator(
      onRefresh: () async => context.read<EmployeesListBloc>().add(const EmployeesListEvent.refreshed()),
      strokeWidth: 3.0,
      child: _buildList(context, employees, includeDeleted, nameLike),
    );
  }

  Widget _buildList(BuildContext context, List<Employee> employees, bool includeDeleted, String? nameLike) {
    return ListView.builder(
      itemCount: employees.length + 1,
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return FilterHeader(
            includeDeleted: includeDeleted,
            toggleIncludeDeleted: (_) =>
                context.read<EmployeesListBloc>().add(const EmployeesListEvent.toggleIncludeDeleted()),
          );
        }
        Employee employee = employees[index - 1];
        initializeDateFormatting('uk_UA');
        return Dismissible(
          key: ValueKey<Employee>(employee),
          onUpdate: (DismissUpdateDetails details) => setState(() => _swipeProgress = details.progress),
          background: DismissibleBackgroundBuilder(
            swipeProgress: _swipeProgress,
            color: Colors.green,
            contentColumn: DismissibleBackgroundBuilder.wrapInColumn(const <Widget>[
              Icon(Icons.edit, color: Colors.white),
              Text(
                'Edit',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
              ),
            ]),
          ),
          secondaryBackground: DismissibleBackgroundBuilder(
            swipeProgress: _swipeProgress,
            color: employee.isDeleted ? Colors.orange : Colors.red,
            direction: DismissDirection.endToStart,
            contentColumn: DeleteOrRestoreAction.dismissible(isDeleted: employee.isDeleted),
          ),
          confirmDismiss: (direction) async {
            if (direction == DismissDirection.endToStart) {
              return await showDialog(
                context: context,
                builder: (_) => BlocProvider.value(
                  value: EmployeesListBloc(RepositoryProvider.of<EmployeeRepository>(context)),
                  child: employee.isDeleted
                      ? _yesNoRestoreDialog(context, employee)
                      : _yesNoDeleteDialog(context, employee),
                ),
              );
            } else {
              final rebuild = await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => RepositoryProvider.value(
                    value: RepositoryProvider.of<EmployeeRepository>(context),
                    child: RepositoryProvider.value(
                      value: RepositoryProvider.of<SpecialtyRepository>(context),
                      child: EmployeeAddPage(employee: employee),
                    ),
                  ),
                ),
              );

              if (rebuild == true && context.mounted) {
                context.read<EmployeesListBloc>().add(const EmployeesListEvent.refreshed());
              }
            }

            return null;
          },
          child: Card(
            child: ListTile(
              leading: Text(employee.id.toString()),
              title: Row(
                children: [
                  Expanded(
                    child: Text(employee.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  if (employee.isDeleted) DeletedAtListLabel(deletedAt: employee.deletedAt),
                ],
              ),
              subtitle: Text(employee.specialty.name),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: EmployeeDetailsCubit(RepositoryProvider.of<EmployeeRepository>(context)),
                    child: EmployeePage(employeeId: employee.id as int),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _yesNoDeleteDialog(BuildContext context, Employee employee) {
    return ActionYesNoIndexAlertDialog(
      title: 'Delete employee',
      content: 'Are you sure you want to delete "${employee.name} (${employee.specialty.name})"?',
      trueText: 'Delete',
      callback: (bool isApprove) async {
        if (isApprove) {
          context.read<EmployeesListBloc>().add(EmployeesListEvent.softDeleted(employeeId: employee.id as int));

          showSnackBar(context, 'You deleted employee ${employee.toString()}');
        }
      },
    );
  }

  Widget _yesNoRestoreDialog(BuildContext context, Employee employee) {
    return ActionYesNoIndexAlertDialog(
      title: 'Restore employee',
      content: 'Are you sure you want to restore ${employee.name} (${employee.specialty.name})?',
      trueText: 'Restore',
      callback: (bool isApprove) async {
        if (isApprove) {
          context.read<EmployeesListBloc>().add(EmployeesListEvent.restored(employeeId: employee.id as int));

          showSnackBar(context, 'You restored employee ${employee.toString()}');
        }
      },
    );
  }
}
