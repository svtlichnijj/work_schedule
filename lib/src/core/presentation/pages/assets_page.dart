import 'package:flutter/material.dart';
import 'package:work_schedule/src/core/presentation/pages/employees_list_tab.dart';
import 'package:work_schedule/src/core/presentation/pages/services_list_tab.dart';
import 'package:work_schedule/src/core/presentation/pages/specialties_list_tab.dart';
import 'package:work_schedule/src/features/room/room.dart';

class AssetsPage extends StatelessWidget {
  const AssetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          flexibleSpace: const SafeArea(
            child: TabBar(
              tabs: <Widget>[
                Tab(text: 'Employees'),
                Tab(text: 'Services'),
                Tab(text: 'Specialties'),
                Tab(text: 'Rooms'),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: <Widget>[EmployeesListTab(), const ServicesListTab(), SpecialtiesListTab(), const RoomListPage()],
        ),
      ),
    );
  }
}
