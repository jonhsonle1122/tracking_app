import 'package:dio/dio.dart';

class ApiInterceptor extends Interceptor {
  final String apiKey;

  ApiInterceptor(this.apiKey);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.queryParameters.addAll({'api_key': apiKey});
    super.onRequest(options, handler);
  }
}

