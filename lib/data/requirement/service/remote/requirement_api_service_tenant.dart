import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../util/dependancies.dart';
import '../../../shared/service/local/generateCredential.dart';
import '../../../shared/service/remote/BaseApiService.dart';
import '../../../shared/service/remote/api_url_current.dart';
import '../../../shared/service/remote/network.dart';

class RequirementApiServiceTenant extends BaseApiService {
  final secureStorage = ApiUrlCurrentKey(getIt<SharedPreferences>());

  RequirementApiServiceTenant();

  Future<Dio> _getDio() async {
    final baseUrl = await secureStorage.getApiUrl();
    return Network.createHttpClient(
      baseUrl: baseUrl!,
      apiKey: Security.result.xApiKey,
      apiSignature: Security.result.xApiSignature,
      timestamp: Security.result.xApiTimestamp,
      debugMode: true,
    );
  }
}
