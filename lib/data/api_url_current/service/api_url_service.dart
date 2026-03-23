import 'package:dio/dio.dart';

import '../../../app/config/environment.dart';
import '../../../util/dependancies.dart';
import '../../shared/service/local/secure_storage.dart';
import '../../shared/service/remote/BaseApiService.dart';
import '../../shared/service/remote/interceptors/auth_token_interceptor.dart';
import 'model/api_url_current_response.dart';

class ApiUrlService extends BaseApiService {
  final Dio client;
  final secureStorage = getIt<SecureStorage>();
  final environment = getIt<Environment>();

  ApiUrlService(this.client);

  Future<ApiUrlCurrentResponse> device({required String country}) async {
    try {
      final response = await client.get('/topup/$country/');
      if (response.statusCode == 200) {
        return ApiUrlCurrentResponse.fromJson(response.data);
      } else {
        throw DioException(
          requestOptions: RequestOptions(path: ''),
          response: Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 201,
            data: response.data,
          ),
        );
      }
    } catch (ex) {
      throw mapToError(ex);
    }
  }

  Dio _getDio() {
    return client
      ..interceptors.add(
        AuthTokenInterceptor(secureStorage.getUserAuthToken()),
      );
  }
}
