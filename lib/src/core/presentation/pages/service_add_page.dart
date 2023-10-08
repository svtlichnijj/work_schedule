import 'package:flutter/material.dart';
import 'package:work_schedule/src/core/data/models/model.dart';
import 'package:work_schedule/src/core/data/models/service.dart';
import 'package:work_schedule/src/core/presentation/widgets/service_add_widget.dart';

class ServiceAddPage extends StatelessWidget {
  final Service? service;

  const ServiceAddPage({Key? key, required this.service}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          !(service?.id != null && service!.id > Model.idForCreating)
              ? 'Add service Form'
              : 'Edit service form of ${service?.name}',
        ),
      ),
      body: ServiceAddWidget(service: service),
    );
  }
}
