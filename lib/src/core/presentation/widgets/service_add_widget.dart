import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/domain/blocs/service_form_bloc/service_form_bloc.dart';
import 'package:work_schedule/src/core/domain/entities/service.dart';
import 'package:work_schedule/src/core/domain/repositories/service_repository.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/action_yes_no_index_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/show_snack_bar.dart';
import 'package:work_schedule/src/core/presentation/widgets/libraries/wheel_scroll/wheels_scroll_widget.dart';

class ServiceAddWidget extends StatefulWidget {
  final Service? service;

  const ServiceAddWidget({Key? key, required this.service}) : super(key: key);

  @override
  State<ServiceAddWidget> createState() => _ServiceAddWidgetState();
}

class _ServiceAddWidgetState extends State<ServiceAddWidget> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.service?.name ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ServiceFormBloc>(
      create: (context) => ServiceFormBloc(context.read<ServiceRepository>(), widget.service),
      child: BlocConsumer<ServiceFormBloc, ServiceFormState>(
        listener: (contextListener, state) {
          if (state.status == ServiceFormStatus.success) {
            showSnackBar(contextListener, state.message);
            Navigator.pop(contextListener, true);
          } else if (state.status == ServiceFormStatus.failure) {
            if (state.message.isNotEmpty) {
              showSnackBarRetry(contextListener, state.message, () {
                contextListener.read<ServiceFormBloc>().add(const ServiceFormSubmitted());
              });
            }
          }
        },
        builder: (context, serviceState) {
          return Form(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) async {
              if (didPop) return;
              bool? shouldPop = serviceState.service == serviceState.initialService;

              if (!shouldPop) {
                shouldPop = await showDialog<bool>(
                  context: context,
                  builder: (context) {
                    String dialogTitle = 'creation';
                    String dialogContext = 'the continuation of the creation of the Service';

                    if (!serviceState.isAddingService) {
                      dialogTitle = 'editing';
                      dialogContext = 'continuing to edit ${serviceState.service.toString()})';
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
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      _serviceNameField(context, serviceState),
                      WheelsScrollWidget.callbackDuration(
                        isShowCaptions: true,
                        onWheelScrolledDuration: (Duration duration) {
                          context.read<ServiceFormBloc>().add(ServiceDurationChanged(duration));
                        },
                        initialTimerDuration: serviceState.service.duration,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 45.0),
                  child: serviceState.errorText == null && serviceState.status != ServiceFormStatus.submitting
                      ? _primaryButton(context)
                      : _disabledButton(context),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _serviceNameField(BuildContext context, ServiceFormState serviceState) {
    return SizedBox(
      height: 110,
      child: TextFormField(
        controller: _nameController,
        decoration: InputDecoration(
          label: const Text('Name'),
          errorText: serviceState.errorText,
          suffix: serviceState.status == ServiceFormStatus.validating
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 3))
              : null,
        ),
        onChanged: (String name) {
          context.read<ServiceFormBloc>().add(ServiceNameChanged(name));
        },
      ),
    );
  }

  ElevatedButton _primaryButton(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(Theme.of(context).colorScheme.primary)),
      onPressed: () => context.read<ServiceFormBloc>().add(const ServiceFormSubmitted()),
      child: _getSubmitButtonChild(context.read<ServiceFormBloc>().state),
    );
  }

  ElevatedButton _disabledButton(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(Theme.of(context).disabledColor)),
      onPressed: null,
      child: _getSubmitButtonChild(context.read<ServiceFormBloc>().state),
    );
  }

  Widget _getSubmitButtonChild(ServiceFormState serviceState) {
    List<Widget> rowChildren = [Text(serviceState.isAddingService ? 'Add service' : 'Edit service')];

    if (serviceState.status == ServiceFormStatus.submitting) {
      rowChildren.insert(0, const CircularProgressIndicator());
    }

    return Row(children: rowChildren);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
