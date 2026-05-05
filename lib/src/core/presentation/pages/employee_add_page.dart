import 'package:flutter/material.dart';
import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/presentation/widgets/employee_add_widget.dart';

class EmployeeAddPage extends StatelessWidget {
  final Employee employee;

  const EmployeeAddPage({Key? key, required this.employee}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(employee.isEmpty ? 'Add employee Form' : 'Edit employee form of ${employee.name}'),
      ),
      body: EmployeeAddWidget(employee: employee),
    );
  }
}
