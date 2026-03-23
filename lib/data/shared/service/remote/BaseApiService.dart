import 'package:dio/dio.dart';
import 'package:logging_flutter/logging_flutter.dart';

import '../../../../app/config/Constants_error.dart';
import '../../../authentication/service/remote/model/auth_api_model.dart';
import '../../error/data_error.dart';
import 'model/api_error_response.dart';

abstract class BaseApiService {
  dynamic mapToError(Object exception) {
    if (exception is DioError) {
      Flogger.i(
        "Dio Error has occurred while making a request with status code: ${exception.response?.statusCode} || ${exception.response?.statusMessage}",
      );
      if (exception.type == DioErrorType.connectionTimeout) {
        return const DataError.unknown(error: ConstantsError.noInternet);
      }
      switch (exception.response?.statusCode) {
        case 404:
          final response = AuthErrorApiResponse.fromJson(
            exception.response!.data,
          );
          return response.error?.code ?? response.error?.message;
        case 409:
          final response = AuthErrorApiResponse.fromJson(
            exception.response?.data,
          );

          return response.error?.message ?? response.error?.code;
        case 403:
          final response = AuthErrorApiResponse.fromJson(
            exception.response!.data,
          );
          return response.error?.code ?? response.error?.message;
        case 500:
          final response = AuthErrorApiResponse.fromJson(
            exception.response!.data,
          );
          return response.error?.code ?? response.error?.message;
        case 402:
          final response = AuthErrorApiResponse.fromJson(
            exception.response!.data,
          );
          return response.error?.code ?? response.error?.message;
        case 401:
          final response = AuthErrorApiResponse.fromJson(
            exception.response!.data,
          );
          return response.error?.code ?? response.error?.message;
        case 400:
          final response = AuthErrorApiResponse.fromJson(
            exception.response!.data,
          );
          return response.error?.code ?? response.error?.message;
        case 503:

          //return response.error ?? response.message;
          return "Serveur distant";
        default:
          try {
            final apiError = ApiErrorResponse.fromJson(
              exception.response!.data,
            );
            if (apiError.status == -1) {
              return DataError.authError(
                reason: apiError.message ?? apiError.response,
              );
            }

            return DataError.apiError(
              reason: apiError.message ?? apiError.response,
            );
          } catch (e) {
            if (exception.error.toString().contains('SocketException') ||
                exception.error.toString().contains('uri')) {
              return const DataError.unknown(error: ConstantsError.noInternet);
            }
            if (exception.error.toString().contains('<br />')) {
              return const DataError.unknown(error: 'remote_server_error');
            }

            return DataError.unknown(error: exception.error);
          }
      }
    } else {
      Flogger.i(
        "An unknown error has occurred while making a request - $exception",
      );
      return DataError.unknown(error: exception);
    }
  }
}
