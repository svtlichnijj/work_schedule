import 'package:work_schedule/src/core/domain/validation/validation_exception.dart';
import 'package:work_schedule/src/features/client/domain/entities/client.dart';
import 'package:work_schedule/src/features/client/domain/entities/client_contact.dart';

abstract final class ClientValidator {
  static const int nameMaxLength = 50;
  static const int phoneMinLength = 5;
  static const int phoneMaxLength = 15;
  static const int notesMaxLength = 500;
  static const int contactsMaxCount = 10;
  static const int contactValueMaxLength = 100;

  static const String nameRequired = 'Required field';
  static const String nameTooLong = 'Name is too long (max $nameMaxLength)';
  static const String surnameTooLong = 'Surname is too long (max $nameMaxLength)';
  static const String phoneInvalid = 'Phone: digits only, $phoneMinLength-$phoneMaxLength digits';
  static const String notesTooLong = 'Notes are too long (max $notesMaxLength)';
  static const String emailInvalid = 'Enter a valid email';
  static const String contactValueRequired = 'Contact value is required';
  static const String tooManyContacts = 'Too many contacts (max $contactsMaxCount)';
  static const String contactValueTooLong = 'Contact is too long (max $contactValueMaxLength)';

  static const String saveFailed = 'Could not save the client';
  static const String deleteFailed = 'Could not delete the client';
  static const String restoreFailed = 'Could not restore the client';

  static String? name(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return nameRequired;
    if (v.length > nameMaxLength) return nameTooLong;
    return null;
  }

  static String? surname(String? value) => (value?.trim().length ?? 0) > nameMaxLength ? surnameTooLong : null;

  static String? phoneNumber(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return null;
    if (!_digitsOnly.hasMatch(v) || v.length < phoneMinLength || v.length > phoneMaxLength) return phoneInvalid;
    return null;
  }

  static final RegExp _digitsOnly = RegExp(r'^\d+$');

  static String? notes(String? value) => (value ?? '').length > notesMaxLength ? notesTooLong : null;

  static String? contactValue(ClientContactType type, String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return contactValueRequired;
    if (v.length > contactValueMaxLength) return contactValueTooLong;
    if (type == ClientContactType.email && !v.contains('@')) return emailInvalid;
    return null;
  }

  static String? contacts(List<ClientContact>? list) {
    if (list == null) return null;

    if (list.any((c) => c.value.trim().isEmpty)) {
      return contactValueRequired;
    }

    if (list.length > contactsMaxCount) {
      return tooManyContacts;
    }

    for (final c in list) {
      final error = contactValue(c.type, c.value);
      if (error != null) return error;
    }

    return null;
  }

  static List<String> validate(Client c) => [
    name(c.name),
    surname(c.surname),
    phoneNumber(c.phoneNumber),
    notes(c.notes),
    contacts(c.contacts),
  ].nonNulls.toList();

  static String describe(Object error, {required String fallback}) =>
      error is ValidationException ? error.toString() : '$fallback: $error';
}
