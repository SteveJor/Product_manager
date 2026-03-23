import 'package:dio/dio.dart';

class ApiKeyInterceptor extends Interceptor {
  final String apiKey;
  final String apiSignature;
  final String timestamp;

  ApiKeyInterceptor(this.apiKey, this.apiSignature, this.timestamp);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['x-api-key'] = apiKey;
    options.headers['x-api-signature'] = apiSignature;
    options.headers['x-api-timestamp'] = timestamp;
    super.onRequest(options, handler);
  }
}
