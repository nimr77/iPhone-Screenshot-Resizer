import 'package:dio/dio.dart';

import '../../domain/models/update_info.dart';
import '../../domain/repositories/version_check_repository.dart';

/// Hits pub.dev's public JSON API to find the latest published version of
/// the `nocterm` package. This is the app's one genuine use of Dio: a
/// simple, optional network call the user explicitly triggers from the menu.
class PubDevVersionCheckRepository implements VersionCheckRepository {
  static const _packageName = 'nocterm';

  final Dio _dio;

  PubDevVersionCheckRepository(this._dio);

  @override
  Future<UpdateInfo> checkNoctermVersion({
    required String currentVersion,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'https://pub.dev/api/packages/$_packageName',
      options: Options(
        sendTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      ),
    );

    final latest = response.data?['latest'] as Map<String, dynamic>?;
    final latestVersion = latest?['version'] as String? ?? currentVersion;

    return UpdateInfo(
      currentVersion: currentVersion,
      latestVersion: latestVersion,
    );
  }
}
