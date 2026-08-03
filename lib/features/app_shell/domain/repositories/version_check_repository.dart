import '../models/update_info.dart';

/// Checks the currently pinned `nocterm` version against pub.dev.
abstract class VersionCheckRepository {
  Future<UpdateInfo> checkNoctermVersion({required String currentVersion});
}
