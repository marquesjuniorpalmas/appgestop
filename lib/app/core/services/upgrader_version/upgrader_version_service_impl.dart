import 'package:upgrader/upgrader.dart';
import './upgrader_version_service.dart';

class UpgraderVersionServiceImpl implements UpgraderVersionService {
  Upgrader _upgrader;

  UpgraderVersionServiceImpl() : _upgrader = _createUpgrader();

  static Upgrader _createUpgrader() {
    return Upgrader(
      messages: UpgraderMessages(code: 'pt'),
    );
  }

  @override
  Upgrader get upgrader => _upgrader;

  @override
  Future<void> checkVersion() async {
    await Upgrader.clearSavedSettings();
    _upgrader = _createUpgrader();
    await _upgrader.initialize();
  }
}
