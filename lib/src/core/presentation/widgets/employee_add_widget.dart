import 'package:flutter/material.dart';

import 'package:work_schedule/src/core/data/models/employee.dart';
import 'package:work_schedule/src/core/data/models/model.dart';
import 'package:work_schedule/src/core/data/models/specialty.dart';
import 'package:work_schedule/src/core/data/repositories/employee_repository.dart';
import 'package:work_schedule/src/core/data/repositories/specialty_repository.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/action_yes_no_index_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/text_container.dart';

class EmployeeAddWidget extends StatefulWidget {
  final Employee? employee;

  const EmployeeAddWidget({Key? key, required this.employee}) : super(key: key);

  @override
  State<EmployeeAddWidget> createState() => _EmployeeAddWidgetState();
}

class _EmployeeAddWidgetState extends State<EmployeeAddWidget> {
  final _formKey = GlobalKey<FormState>();
  late List<Specialty> specialties = [];
  late final bool _isAddingEmployee;
  late final Employee _employeeEntering;
  late Employee _employeeUpserting;

  @override
  void initState() {
    super.initState();

    _fillSpecialties();
    _fillEmployees();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _getEmployeeAddForm(context, widget.employee),
      builder: (BuildContext context, AsyncSnapshot<Widget> snapshot) {
        if (snapshot.hasData) {
          return snapshot.data!;
        } else if (snapshot.hasError) {
          return Center(
            child: TextContainer(text: "Can't load \"Add employee Form\"\nError: ${snapshot.error}"),
          );
        } else {
          return const Center(
              child: CircularProgressIndicator(
            backgroundColor: Colors.blueAccent,
          ));
        }
      },
    );
  }

  Future<Widget> _getEmployeeAddForm(BuildContext context, Employee? employee) async {
    if (specialties.isEmpty) {
      await _fillSpecialties();
    }

    return Scaffold(
      body: Form(
        key: _formKey,
        onWillPop: () async {
          bool? shouldPop = _employeeUpserting.isEqualsEmployees(_employeeEntering);

          if (!shouldPop) {
            shouldPop = await showDialog<bool>(
              context: context,
              builder: (context) {
                String dialogContext = 'the continuation of the creation of the Employee';

                if (!_isAddingEmployee) {
                  dialogContext =
                      'continuing to edit ${_employeeUpserting.name} (${_employeeUpserting.specialty.name})';
                }

                return ActionYesNoIndexAlertDialog(
                    content: 'Are you sure you want to cancel $dialogContext ?',
                    falseText: 'Stay',
                    trueText: 'Leave',
                    callback: (isApprove) => {});
              },
            );
          }

          return shouldPop!;
        },
        child: Column(
          children: <Widget>[
            Expanded(
                child: ListView(children: [
              TextFormField(
                initialValue: _employeeUpserting.name,
                decoration: const InputDecoration(
                  label: Text('Name'),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Name';
                  }

                  return null;
                },
                onChanged: (String? value) {
                  setState(() {
                    _employeeUpserting.name = value!;
                  });
                },
                onSaved: (String? value) {
                  _employeeUpserting.name = value!;
                },
              ),
              DropdownButtonFormField(
                value: _employeeUpserting.specialty.id != Model.idForCreating ? _employeeUpserting.specialty.id : null,
                items: specialties.map<DropdownMenuItem<int>>((Specialty specialty) {
                  return DropdownMenuItem<int>(
                    value: specialty.id,
                    child: Text(specialty.name),
                  );
                }).toList(),
                decoration: const InputDecoration(
                  label: Text('Specialty'),
                ),
                validator: (int? value) {
                  if (value == null) {
                    return 'Please choice Specialty';
                  }

                  if (!specialties.any((specialty) => specialty.id == value)) {
                    return 'Please choice correct Specialty';
                  }

                  return null;
                },
                onChanged: (int? value) {
                  setState(() {
                    _employeeUpserting.setSpecialtyId(value!);
                  });
                },
                onSaved: (int? value) {
                  _employeeUpserting.specialty = specialties.firstWhere((specialty) => specialty.id == value);
                },
              ),
            ])),
            Padding(
              padding: const EdgeInsets.only(bottom: 45.0),
              child: ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState?.save();
                    _showSnackBar(context, 'Processing Data');
                    await _upsertEmployee(context);
                  }
                },
                child: Text(
                  _isAddingEmployee ? 'Add employee' : 'Edit employee',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _fillSpecialties() async {
    specialties = await SpecialtyRepository().getAllSpecialties();
  }

  Future<void> _fillEmployees() async {
    _isAddingEmployee = !(widget.employee?.id != null && widget.employee!.id > Model.idForCreating);

    if (_isAddingEmployee) {
      _employeeEntering = Employee(name: '', specialty: Specialty(name: ''));
      _employeeUpserting = Employee(name: '', specialty: Specialty(name: ''));
    } else {
      _employeeEntering = Employee.fromMapWithSpecialty(widget.employee!.toMapWithSpecialty());
      _employeeUpserting = Employee.fromMapWithSpecialty(widget.employee!.toMapWithSpecialty());
    }
  }

  void _showSnackBar(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(text),
      duration: const Duration(seconds: 5),
    ));
  }

  Future<void> _upsertEmployee(BuildContext context) async {
    int employeeIdOrUpdateCount;
    EmployeeRepository employeeRepository = EmployeeRepository();
    String successSnackMessage = '';

    if (_isAddingEmployee) {
      employeeIdOrUpdateCount = await employeeRepository.createEmployee(_employeeUpserting);
      successSnackMessage = 'Created Employee #$employeeIdOrUpdateCount';
    } else {
      employeeIdOrUpdateCount = await employeeRepository.updateEmployee(_employeeUpserting);
      successSnackMessage = 'Edited Employee #${_employeeUpserting.id}';
    }

    if (mounted) {
      Navigator.pop(context, _employeeUpserting != _employeeEntering);

      if (employeeIdOrUpdateCount > Model.idForCreating) {
        _showSnackBar(context, successSnackMessage);
      } else {
        _showSnackBar(context, 'Error: $employeeIdOrUpdateCount');
      }
    }
  }
}
