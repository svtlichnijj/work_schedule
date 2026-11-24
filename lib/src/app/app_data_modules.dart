import 'package:work_schedule/src/core/data/bootstrap/data_module.dart';
import 'package:work_schedule/src/features/client/client.dart' show ClientDataModule;
import 'package:work_schedule/src/features/event/event.dart' show AppointmentDataModule;
import 'package:work_schedule/src/features/room/room.dart' show RoomDataModule;

const appDataModules = <DataModule>[RoomDataModule(), ClientDataModule(), AppointmentDataModule()];
