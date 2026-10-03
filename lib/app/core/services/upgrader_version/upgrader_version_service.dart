import 'package:upgrader/upgrader.dart';

abstract interface class UpgraderVersionService {
  Upgrader get upgrader;
  Future<void> checkVersion();
}
