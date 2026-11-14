import 'package:flutter/material.dart';

class IdPickerField extends FormField<int> {
  IdPickerField({
    super.key,
    required String label,
    required Map<int, String> options,
    required ValueChanged<int?> onChanged,
    super.initialValue,
    super.validator,
    super.enabled,
  }) : super(
         builder: (state) => InkWell(
           onTap: !enabled
               ? null
               : () async {
                   final picked = await showIdPicker(
                     state.context,
                     title: label,
                     options: options,
                     selected: state.value,
                   );
                   if (picked?.id != null) {
                     state.didChange(picked!.id);
                     onChanged(picked.id);
                   }
                 },
           child: InputDecorator(
             decoration: InputDecoration(
               labelText: label,
               errorText: state.errorText,
               suffixIcon: const Icon(Icons.arrow_drop_down),
             ),
             child: Text(state.value == null ? '-' : (options[state.value] ?? '#${state.value}')),
           ),
         ),
       );
}

Future<({int? id})?> showIdPicker(
  BuildContext context, {
  required String title,
  required Map<int, String> options,
  int? selected,
  bool allowAny = false,
}) => showModalBottomSheet<({int? id})>(
  context: context,
  isScrollControlled: true,
  builder: (sheetContext) => SafeArea(
    child: ListView(
      shrinkWrap: true,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(title, style: Theme.of(sheetContext).textTheme.titleMedium),
        ),
        if (allowAny) ListTile(title: const Text('Any'), onTap: () => Navigator.pop(sheetContext, (id: null))),
        for (final e in options.entries)
          ListTile(
            title: Text(e.value),
            selected: e.key == selected,
            onTap: () => Navigator.pop(sheetContext, (id: e.key)),
          ),
      ],
    ),
  ),
);
