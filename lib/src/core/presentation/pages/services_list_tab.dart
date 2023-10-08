import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/domain/blocs/service_bloc/service_bloc.dart';
import 'package:work_schedule/src/core/domain/blocs/services_list_bloc/services_list_bloc.dart';
import 'package:work_schedule/src/core/presentation/pages/service_add_page.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/timer_snack_bar.dart';
import 'package:work_schedule/src/core/presentation/widgets/libraries/extendable_fab/expandable_action_button.dart';
import 'package:work_schedule/src/core/presentation/widgets/libraries/extendable_fab/expandable_fab.dart';
import 'package:work_schedule/src/core/presentation/widgets/services_list_widget.dart';

class ServicesListTab extends StatefulWidget {
  const ServicesListTab({Key? key}) : super(key: key);

  @override
  State<ServicesListTab> createState() => _ServicesListTabState();
}

class _ServicesListTabState extends State<ServicesListTab> {
  final _serviceSearchNameFormController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ServicesListBloc>(
          create: (_) => ServicesListBloc(),
        ),
        BlocProvider<ServiceBloc>(
          create: (_) => ServiceBloc(),
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<ServicesListBloc, ServicesListState>(
            listener: (context, state) {
              if (state is ServicesListError) {
                _showSnackBar(context, state.message);
              }
            },
          ),
          BlocListener<ServiceBloc, ServiceState>(
            listener: (context, state) {
              if (state is ServiceDeleteSuccess) {
                _showSnackBar(context, 'Deleted service #${state.serviceId}');
                timerSnackBar(
                  context: context,
                  contentText: 'You can restore a deleted service ${state.serviceId.toString()}',
                  second: 10,
                  action: () => {context.read<ServiceBloc>().add(ServiceUndeleted(state.serviceId))},
                );
              }
            },
          ),
        ],
        child: BlocBuilder<ServicesListBloc, ServicesListState>(
          builder: (context, state) {
            return Scaffold(
              body: BlocProvider.value(value: context.read<ServicesListBloc>(), child: const ServicesListWidget()),
              floatingActionButton: ExpandableFab(
                children: getExpandableFab(context, state),
              ),
            );
          },
        ),
      ),
    );
  }

  List<ExpandableActionButton> getExpandableFab(BuildContext context, ServicesListState state) {
    List<ExpandableActionButton> expandableActionButton = [
      ExpandableActionButton(
        icon: const Icon(Icons.search),
        onPressed: () => _showServiceSearchSheet(context),
      ),
    ];

    if (state is ServicesListFilterState &&
        [ServicesListFilterStatus.editing, ServicesListFilterStatus.filtered].contains(state.status)) {
      expandableActionButton.add(
        ExpandableActionButton(
          icon: const Icon(Icons.cleaning_services_rounded),
          onPressed: () => context.read<ServicesListBloc>().add(const ServicesListStarted(nameLike: null)),
        ),
      );
    }

    expandableActionButton.add(
      ExpandableActionButton(
        icon: const Icon(Icons.add),
        onPressed: () async => await Navigator.of(context).push(MaterialPageRoute(
          builder: (contextRoute) =>
              BlocProvider.value(value: context.read<ServiceBloc>(), child: const ServiceAddPage(service: null)),
        )),
      ),
    );

    return expandableActionButton;
  }

  void _showServiceSearchSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return BlocProvider.value(
          value: context.read<ServicesListBloc>(),
          child: BlocConsumer<ServicesListBloc, ServicesListState>(
            listenWhen: (previous, current) {
              if (previous is ServicesListFilterState && current is ServicesListFilterState) {
                return previous.status == ServicesListFilterStatus.submitting &&
                    current.status != ServicesListFilterStatus.submitting;
              } else {
                return true;
              }
            },
            listener: (context, state) {
              if (state is ServicesListError) {
                _showSnackBar(context, state.message);
              }
            },
            builder: (context, servicesListState) {
              bool isServicesListFilterState = servicesListState is ServicesListFilterState;

              return Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Container(
                  color: Colors.transparent,
                  child: Container(
                    height: 160,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(10.0), topRight: Radius.circular(10.0)),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15, top: 25.0, right: 15, bottom: 30),
                      child: ListView(
                        children: <Widget>[
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Expanded(
                                child: TextFormField(
                                  controller: _serviceSearchNameFormController,
                                  textInputAction: TextInputAction.next,
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
                                  autofocus: true,
                                  decoration: InputDecoration(
                                    hintText: 'Search for service...',
                                    errorText: (isServicesListFilterState &&
                                            servicesListState.status == ServicesListFilterStatus.failed)
                                        ? servicesListState.errorText
                                        : null,
                                    labelText: 'Search *',
                                    labelStyle: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                    contentPadding: const EdgeInsets.all(16),
                                    suffix: isServicesListFilterState && servicesListState.isCheckingServiceName
                                        ? ConstrainedBox(
                                            constraints: BoxConstraints.tight(const Size(15, 15)),
                                            child: const CircularProgressIndicator(strokeWidth: 3),
                                          )
                                        : null,
                                  ),
                                  onChanged: (value) {
                                    context
                                        .read<ServicesListBloc>()
                                        .add(ServicesListFilterNameChanged(serviceName: value));
                                  },
                                  autocorrect: false,
                                  keyboardType: TextInputType.text,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 5, top: 30),
                                child: CircleAvatar(
                                  backgroundColor: isServicesListFilterState && servicesListState.canSubmit
                                      ? Theme.of(context).colorScheme.primary
                                      : Theme.of(context).disabledColor,
                                  radius: 18,
                                  child: isServicesListFilterState &&
                                          servicesListState.status == ServicesListFilterStatus.submitting
                                      ? const CircularProgressIndicator()
                                      : IconButton(
                                          icon: const Icon(
                                            Icons.search,
                                            size: 22,
                                            color: Colors.white,
                                          ),
                                          onPressed: isServicesListFilterState && servicesListState.canSubmit
                                              ? () {
                                                  context.read<ServicesListBloc>().add(ServicesListFilterSubmitted(
                                                      serviceName: _serviceSearchNameFormController.text));
                                                }
                                              : null,
                                        ),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _showSnackBar(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(text),
      duration: const Duration(seconds: 5),
    ));
  }

  @override
  dispose() {
    _serviceSearchNameFormController.dispose();
    super.dispose();
  }
}
