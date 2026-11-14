import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:work_schedule/src/core/domain/blocs/service_action_cubit/service_action_cubit.dart';
import 'package:work_schedule/src/core/domain/blocs/services_list_bloc/services_list_bloc.dart';
import 'package:work_schedule/src/core/domain/entities/service.dart';
import 'package:work_schedule/src/core/domain/repositories/service_repository.dart';
import 'package:work_schedule/src/core/presentation/pages/service_add_page.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/action_yes_no_index_alert_dialog.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/delete_or_restore_action.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/deleted_at_list_label.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/filter_header.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/loading_data.dart';
import 'package:work_schedule/src/core/presentation/widgets/common/show_snack_bar.dart';
import 'package:work_schedule/src/core/presentation/widgets/enums/crud_menu_items.dart';

class ServicesListWidget extends StatelessWidget {
  const ServicesListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ServicesListBloc, ServicesListState>(
      listener: (context, state) {
        if (state is ServicesListError) {
          showSnackBar(context, state.message);
        }
      },
      builder: (context, servicesListState) {
        if (servicesListState is ServicesListInitial) {
          context.read<ServicesListBloc>().add(const ServicesListStarted(nameLike: null));
          return loadingData();
        } else if (servicesListState is ServicesListLoading) {
          return loadingData();
        } else if (servicesListState is ServicesListLoaded) {
          return _getServiceCardWidget(context, servicesListState.services, servicesListState.includeDeleted);
        } else if (servicesListState is ServicesListFilterState) {
          return _getServiceCardWidget(context, servicesListState.services, servicesListState.includeDeleted);
        } else {
          return loadingData();
        }
      },
    );
  }

  Widget _getServiceCardWidget(BuildContext context, List<Service> services, bool includeDeleted) {
    return ListView.builder(
      itemCount: services.length + 1,
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return FilterHeader(
            includeDeleted: includeDeleted,
            toggleIncludeDeleted: (_) => context.read<ServicesListBloc>().add(ServicesListToggleIncludeDeleted()),
          );
        }
        Service service = services[index - 1];

        return Card(
          child: ListTile(
            title: Row(
              children: [
                Expanded(child: Text(service.name)),
                if (service.isDeleted) DeletedAtListLabel(deletedAt: service.deletedAt),
              ],
            ),
            trailing: PopupMenuButton<CrudMenuItems>(
              icon: const Icon(Icons.more_vert),
              itemBuilder: (BuildContext context) {
                return <PopupMenuEntry<CrudMenuItems>>[
                  const PopupMenuItem(
                    value: CrudMenuItems.edit,
                    child: Row(
                      children: [
                        Icon(Icons.edit, color: Colors.green),
                        Text('Edit'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: service.isDeleted ? CrudMenuItems.restore : CrudMenuItems.delete,
                    child: DeleteOrRestoreAction.popup(isDeleted: service.isDeleted),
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
      final bool? serviceEdited = await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => RepositoryProvider.value(
            value: context.read<ServiceRepository>(),
            child: ServiceAddPage(service: service),
          ),
        ),
      );

      if (serviceEdited == true && context.mounted) {
        context.read<ServicesListBloc>().add(const ServicesListStarted(nameLike: null));
      }
    } else if (crudMenuItem == CrudMenuItems.delete) {
      await showDialog(
        context: context,
        builder: (_) {
          return BlocProvider.value(
            value: context.read<ServiceActionCubit>(),
            child: BlocConsumer<ServiceActionCubit, ServiceActionState>(
              listener: (context, state) {
                if (state is ServiceDeleteSuccess) {
                  Navigator.pop(context, true);
                } else if (state is ServiceDeleteFailure) {
                  showSnackBarRetry(context, state.message, () {
                    context.read<ServiceActionCubit>().softDeleteService(state.serviceId);
                  });
                }
              },
              builder: (context, state) => _yesNoDeleteDialog(context, state, service),
            ),
          );
        },
      );
    } else if (crudMenuItem == CrudMenuItems.restore) {
      await showDialog(
        context: context,
        builder: (_) {
          return BlocProvider.value(
            value: context.read<ServiceActionCubit>(),
            child: BlocConsumer<ServiceActionCubit, ServiceActionState>(
              listener: (context, state) {
                if (state is ServiceRestoreSuccess) {
                  Navigator.pop(context, true);
                } else if (state is ServiceRestoreFailure) {
                  showSnackBarRetry(context, state.message, () {
                    context.read<ServiceActionCubit>().restoreService(state.serviceId);
                  });
                }
              },
              builder: (context, state) => _yesNoRestoreDialog(context, state, service),
            ),
          );
        },
      );
    } else {
      if (context.mounted) {
        showSnackBar(context, 'Not implemented');
      }
    }
  }

  Widget _yesNoDeleteDialog(BuildContext context, ServiceActionState state, Service service) {
    return ActionYesNoIndexAlertDialog(
      title: 'Are you sure you want to delete service "${service.toString()}" ?',
      trueText: 'Delete',
      callback: (bool isApprove) async {
        if (isApprove) {
          await context.read<ServiceActionCubit>().softDeleteService(service.id as int);
        }
      },
      autoClose: false,
      processing: state is ServiceActionInProgress,
    );
  }

  Widget _yesNoRestoreDialog(BuildContext context, ServiceActionState state, Service service) {
    return ActionYesNoIndexAlertDialog(
      title: 'Are you sure you want to restore service "${service.toString()}" ?',
      trueText: 'Restore',
      callback: (bool isApprove) async {
        if (isApprove) {
          await context.read<ServiceActionCubit>().restoreService(service.id as int);
        }
      },
      autoClose: false,
      processing: state is ServiceActionInProgress,
    );
  }
}
