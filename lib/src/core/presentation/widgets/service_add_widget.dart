import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/data/models/model.dart';
import 'package:work_schedule/src/core/data/models/service.dart';
import 'package:work_schedule/src/core/domain/blocs/service_bloc/service_bloc.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/action_yes_no_index_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/libraries/wheel_scroll/wheels_scroll_widget.dart';

class ServiceAddWidget extends StatefulWidget {
  final Service? service;

  const ServiceAddWidget({Key? key, required this.service}) : super(key: key);

  @override
  State<ServiceAddWidget> createState() => _ServiceAddWidgetState();
}

class _ServiceAddWidgetState extends State<ServiceAddWidget> {
  final _formKey = GlobalKey<FormState>();
  late final bool _isAddingService;
  late final Service _serviceEntering;
  late Service _serviceUpserting;

  @override
  void initState() {
    super.initState();

    _fillServices();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ServiceBloc>(
      create: (context) => ServiceBloc(),
      child: BlocConsumer<ServiceBloc, ServiceState>(
        listener: (contextListener, state) async {
          if (state is ServiceCreateInProgress || state is ServiceUpdateInProgress) {
            _showSnackBar(contextListener, 'Processing Data...');
          } else if (state is ServiceCreateSuccess || state is ServiceUpdateSuccess) {
            Navigator.pop(context);
          } else if (state is ServiceCreateMessage) {
            _showSnackBar(contextListener, state.message);
          } else if (state is ServiceUpdateMessage) {
            _showSnackBar(contextListener, state.message);
          } else if (state is ServiceMessageErrorState) {
            ServiceEvent action =
                state is ServiceCreateFailure ? ServiceCreated(_serviceUpserting) : ServiceUpdated(_serviceUpserting);

            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(state.message),
              action: SnackBarAction(label: 'Retry', onPressed: () => {context.read<ServiceBloc>().add(action)}),
              duration: const Duration(seconds: 7),
            ));
          }
        },
        builder: (context, serviceState) {
          bool isServiceCheckState = serviceState is ServiceCheckState;

          return Scaffold(
            body: Form(
              key: _formKey,
              onWillPop: () async {
                bool? shouldPop = _serviceUpserting.isEqualsServices(_serviceEntering);

                if (!shouldPop) {
                  shouldPop = await showDialog<bool>(
                    context: context,
                    builder: (context) {
                      String dialogTitle = 'creation';
                      String dialogContext = 'the continuation of the creation of the Service';

                      if (!_isAddingService) {
                        dialogTitle = 'editing';
                        dialogContext = 'continuing to edit ${_serviceUpserting.toString()})';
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

                return shouldPop!;
              },
              child: Column(
                children: <Widget>[
                  Expanded(
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        SizedBox(
                          height: 110,
                          child: TextFormField(
                            initialValue: _serviceUpserting.name,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              label: const Text('Name'),
                              errorText: (isServiceCheckState && serviceState.status == ServiceCheckStatus.failed)
                                  ? serviceState.errorText
                                  : null,
                              suffix: isServiceCheckState && serviceState.isCheckingServiceName
                                  ? const SizedBox.square(
                                      dimension: 18,
                                      child: CircularProgressIndicator(strokeWidth: 3),
                                    )
                                  : null,
                            ),
                            onChanged: (String value) {
                              _serviceUpserting.name = value;
                              context.read<ServiceBloc>().add(ServiceNameChanged(value));
                            },
                            onSaved: (String? value) {
                              _serviceUpserting.name = value!;
                            },
                          ),
                        ),
                        WheelsScrollWidget.callbackDuration(
                          isShowCaptions: true,
                          onWheelScrolledDuration: (Duration duration) {
                            _serviceUpserting.duration = duration;
                          },
                          initialTimerDuration: _serviceUpserting.duration,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 45.0),
                    child: ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: MaterialStatePropertyAll<Color>(isServiceCheckState && serviceState.canSubmit
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).disabledColor),
                      ),
                      onPressed: () async {
                        isServiceCheckState && serviceState.canSubmit ? _upsertService(context) : null;
                      },
                      child: _getSubmitButtonChild(serviceState),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _fillServices() async {
    _isAddingService = !(widget.service?.id != null && widget.service!.id > Model.idForCreating);

    if (_isAddingService) {
      _serviceEntering = Service(name: '', duration: const Duration());
      _serviceUpserting = Service(name: '', duration: const Duration());
    } else {
      _serviceEntering = Service.fromMap(widget.service!.toMap());
      _serviceUpserting = Service.fromMap(widget.service!.toMap());
    }
  }

  void _upsertService(BuildContext context) {
    if (_isAddingService) {
      context.read<ServiceBloc>().add(ServiceCreated(_serviceUpserting));
    } else {
      context.read<ServiceBloc>().add(ServiceUpdated(_serviceUpserting));
    }
  }

  Widget _getSubmitButtonChild(ServiceState serviceState) {
    if (serviceState is ServiceCreateInProgress && serviceState is ServiceUpdateInProgress) {
      return Row(
        children: [
          const CircularProgressIndicator(),
          Text(_isAddingService ? 'Add service' : 'Edit service'),
        ],
      );
    }

    return Text(
      _isAddingService ? 'Add service' : 'Edit service',
    );
  }

  void _showSnackBar(BuildContext context, String text, {int durationSeconds = 5}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(text),
      duration: Duration(seconds: durationSeconds),
    ));
  }
}
