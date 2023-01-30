import 'package:flutter/material.dart';
import 'package:work_schedule/bloc/employee_bloc.dart';
import 'package:work_schedule/view/pages/employee_add_page.dart';
import 'package:work_schedule/view/widgets/employees_list_widget.dart';

class EmployeesListTab extends StatefulWidget {
  const EmployeesListTab({Key? key}) : super(key: key);

  @override
  State<EmployeesListTab> createState() => _EmployeesListTabState();
}

class _EmployeesListTabState extends State<EmployeesListTab> {
  final EmployeeBloc _employeeBloc = EmployeeBloc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EmployeesListWidget(_employeeBloc),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(context,
              MaterialPageRoute(
                  builder: (context) => const EmployeeAddPage(employee: null,)
              )
          ).then((value) async {
            if (value) {
              await _employeeBloc.getEmployees();
            }
          });
        },
      ),
    );
  }

  @override
  dispose() {
    _employeeBloc.dispose();
    super.dispose();
  }
}
