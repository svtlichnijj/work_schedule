import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:work_schedule/src/features/client/application/client_providers.dart';
import 'package:work_schedule/src/features/client/presentation/client_form/widgets/client_form_widget.dart';

class ClientFormPage extends ConsumerWidget {
  const ClientFormPage({super.key, this.clientId});

  final int? clientId;

  static Future<void> open(BuildContext context, {int? clientId}) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ClientFormPage(clientId: clientId)));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = clientId;
    if (id == null) return const ClientFormWidget();

    return ref
        .watch(clientByIdProvider(id, withContacts: true))
        .when(
          loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (e, _) => Scaffold(
            appBar: AppBar(),
            body: Center(child: Text('Error: $e')),
          ),
          data: (client) => ClientFormWidget(initial: client),
        );
  }
}
