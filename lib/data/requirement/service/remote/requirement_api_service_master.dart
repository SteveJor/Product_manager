import 'package:dio/dio.dart';

import '../../../../app/config/constants.dart';
import '../../../../util/dependancies.dart';
import '../../../shared/service/local/generateCredential.dart';
import '../../../shared/service/local/secure_storage.dart';
import '../../../shared/service/remote/BaseApiService.dart';
import '../../../shared/service/remote/network.dart';

class RequirementApiServiceMaster extends BaseApiService {
  final secureStorage = getIt<SecureStorage>();

  RequirementApiServiceMaster();

  Future<Dio> _getDio() async {
    return Network.createHttpClient(
      baseUrl: Constants.apiBaseUrlDev,
      apiKey: Security.result.xApiKey,
      apiSignature: Security.result.xApiSignature,
      timestamp: Security.result.xApiTimestamp,
      debugMode: true,
    );
  }
}
