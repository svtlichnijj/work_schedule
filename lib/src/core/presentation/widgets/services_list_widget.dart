import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_schedule/src/core/constants/enums/crud_menu_items.dart';
import 'package:work_schedule/src/core/data/models/service.dart';
import 'package:work_schedule/src/core/domain/blocs/service_bloc/service_bloc.dart';
import 'package:work_schedule/src/core/domain/blocs/services_list_bloc/services_list_bloc.dart';
import 'package:work_schedule/src/core/presentation/pages/service_add_page.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/action_yes_no_index_alert_dialog.dart';

class ServicesListWidget extends StatefulWidget {
  const ServicesListWidget({Key? key}) : super(key: key);

  @override
  State<ServicesListWidget> createState() => _ServicesListWidgetState();
}

class _ServicesListWidgetState extends State<ServicesListWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ServicesListBloc, ServicesListState>(
      listener: (context, state) {
        if (state is ServicesListError) {
          _showSnackBar(context, state.message);
        }
      },
      builder: (context, servicesListState) {
        if (servicesListState is ServicesListInitial) {
          context.read<ServicesListBloc>().add(const ServicesListStarted(nameLike: null));
          return loadingData();
        } else if (servicesListState is ServicesListLoading) {
          return loadingData();
        } else if (servicesListState is ServicesListLoaded) {
          return _getServiceCardWidget(context, servicesListState.services);
        } else if (servicesListState is ServicesListFilterState) {
          return _getServiceCardWidget(context, servicesListState.services);
        } else {
          return loadingData();
        }
      },
    );
  }

  Widget _getServiceCardWidget(BuildContext context, List<Service> services) {
    return ListView.builder(
      itemCount: services.length,
      itemBuilder: (BuildContext context, int index) {
        Service service = services[index];

        return Card(
          child: ListTile(
            title: Text(service.name),
            trailing: PopupMenuButton<CrudMenuItems>(
              icon: const Icon(Icons.more_vert),
              itemBuilder: (BuildContext context) {
                return <PopupMenuEntry<CrudMenuItems>>[
                  const PopupMenuItem(
                    value: CrudMenuItems.edit,
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit,
                          color: Colors.green,
                        ),
                        Text('Edit'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: CrudMenuItems.delete,
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                        Text('Delete'),
                      ],
                    ),
                  ),
                ];
              },
              onSelected: (CrudMenuItems value) => actionPopUpItemSelected(context, value, service),
            ),
          ),
        );
      },
    );
  }

  Future<void> actionPopUpItemSelected(BuildContext context, CrudMenuItems crudMenuItem, Service service) async {
    if (crudMenuItem == CrudMenuItems.edit) {
      await Navigator.of(context).push(MaterialPageRoute(
          builder: (contextRoute) =>
              BlocProvider.value(value: context.read<ServiceBloc>(), child: ServiceAddPage(service: service))));
    } else if (crudMenuItem == CrudMenuItems.delete) {
      await showDialog(
        context: context,
        builder: (_) {
          return BlocProvider.value(
            value: context.read<ServiceBloc>(),
            child: BlocConsumer<ServiceBloc, ServiceState>(
              listener: (context, state) {
                if (state is ServiceDeleteSuccess) {
                  Navigator.pop(context);
                } else if (state is ServiceDeleteFailure) {
                  _showSnackBarRetry(
                    context,
                    state.message,
                    () => {context.read<ServiceBloc>().add(ServiceDeleted(state.serviceId))},
                  );
                } else if (state is ServiceUndeleteFailure) {
                  _showSnackBarRetry(
                    context,
                    state.message,
                    () => {context.read<ServiceBloc>().add(ServiceUndeleted(state.serviceId))},
                  );
                }
              },
              builder: (context, state) {
                return ActionYesNoIndexAlertDialog(
                  title: 'Are you sure you want to delete service ${service.toString()} ?',
                  trueText: 'Delete',
                  callback: (bool isApprove) {
                    if (isApprove) {
                      context.read<ServiceBloc>().add(ServiceDeleted(service.id));
                    }
                  },
                  autoClose: false,
                  processing: state is ServiceDeleteInProgress,
                );
              },
            ),
          );
        },
      );
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Not implemented')));
      }
    }
  }

  Widget loadingData() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          CircularProgressIndicator(),
          Text(
            'Loading...',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(text),
      duration: const Duration(seconds: 5),
    ));
  }

  void _showSnackBarRetry(BuildContext context, String text, Function onPressed) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(text),
      action: SnackBarAction(
        label: 'Retry',
        onPressed: onPressed(),
      ),
      duration: const Duration(seconds: 7),
    ));
  }
}
