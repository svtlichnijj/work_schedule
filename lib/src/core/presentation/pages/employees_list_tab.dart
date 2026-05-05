import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/data/factory/data_source_factory.dart';
import 'package:work_schedule/src/core/domain/blocs/employee_details_cubit/employee_details_cubit.dart';
import 'package:work_schedule/src/core/domain/blocs/employees_list_bloc/employees_list_bloc.dart';
import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/domain/repositories/employee_repository.dart';
import 'package:work_schedule/src/core/domain/repositories/specialty_repository.dart';
import 'package:work_schedule/src/core/presentation/pages/employee_add_page.dart';
import 'package:work_schedule/src/core/presentation/widgets/employees_list_widget.dart';

class EmployeesListTab extends StatelessWidget {
  EmployeesListTab({super.key});

  final DataSourceFactory _factory = DataSourceFactory.fromEnvironment();
  late final EmployeeRepository _employeeRepository = _factory.createEmployeeRepository();
  late final SpecialtyRepository _specialtyRepository = _factory.createSpecialtyRepository();

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<EmployeeRepository>(create: (_) => _employeeRepository),
        RepositoryProvider<SpecialtyRepository>(create: (_) => _specialtyRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<EmployeesListBloc>(create: (context) => EmployeesListBloc(context.read<EmployeeRepository>())),
          BlocProvider<EmployeeDetailsCubit>(create: (_) => EmployeeDetailsCubit(_.read<EmployeeRepository>()))
        ],
        child: Scaffold(
          body: const EmployeesListWidget(),
          floatingActionButton: FloatingActionButton(
            child: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => RepositoryProvider.value(
                    value: _employeeRepository,
                    child: RepositoryProvider.value(
                      value: _specialtyRepository,
                      child: EmployeeAddPage(employee: Employee.empty()),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
