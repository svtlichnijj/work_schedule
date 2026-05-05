enum CrudMenuItems {
  create('insert'),
  read('get'),
  edit('update'),
  delete('softDelete'),
  restore('restore');

  final String methodName;

  const CrudMenuItems(this.methodName);
}
