mixin SoftDeleteSqlMixin {
  String get columnDeletedAt => 'deleted_at';

  String get rowCreateSoftDeleteColumn {
    return '''
      $columnDeletedAt INTEGER
    ''';
  }

  String onWhereNotDeleted({String alias = ''}) {
    if (alias != '') {
      alias += '.';
    }

    return '$alias$columnDeletedAt IS NULL';
  }

  String onWhereDeleted({String alias = ''}) {
    if (alias != '') {
      alias += '.';
    }

    return '$alias$columnDeletedAt IS NOT NULL';
  }
}
