import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/domain/blocs/employee_details_cubit/employee_details_cubit.dart';
import 'package:work_schedule/src/core/domain/entities/employee.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/text_container.dart';

class EmployeePage extends StatefulWidget {
  final int employeeId;

  const EmployeePage({Key? key, required this.employeeId}) : super(key: key);

  @override
  State<EmployeePage> createState() => _EmployeePageState();
}

class _EmployeePageState extends State<EmployeePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee page'),
      ),
      body: BlocBuilder<EmployeeDetailsCubit, EmployeeDetailsState>(
        builder: (context, state) {
          if (state is EmployeeDetailsInitial) {
            context.read<EmployeeDetailsCubit>().load(widget.employeeId);
          } else if (state is EmployeeDetailsError) {
            return _notFoundEmployee(context);
          } else if (state is EmployeeDetailsLoaded) {
            return _getEmployeeCard(state.employee);
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _notFoundEmployee(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => context.read<EmployeeDetailsCubit>().load(widget.employeeId),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _getEmployeeCard(Employee employee) {
    if (employee.isEmpty) {
      return const Text('Employee is null');
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextContainer(text: 'ID:\t${employee.id}'),
          const SizedBox(height: 8),
          TextContainer(text: 'Name:\t${employee.name}'),
          const SizedBox(height: 8),
          TextContainer(text: 'Specialty:\t${employee.specialty.name}'),
          const SizedBox(height: 8),
          Center(child: Text('#$employee'))
        ],
      ),
    );
  }
}
