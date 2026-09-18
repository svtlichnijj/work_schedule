// enum Backend { sqflite, firestore, sync }
enum Backend { sqflite, firestore }

extension BackendX on Backend {
  static Backend parse(String? value, {Backend defaultBackend = Backend.sqflite}) {
    switch ((value ?? '').toLowerCase()) {
      case 'firestore':
        return Backend.firestore;
      case 'sqflite':
        return Backend.sqflite;
      // case 'sync':
      //   return Backend.sync;
      default:
        return defaultBackend;
    }
  }
}
