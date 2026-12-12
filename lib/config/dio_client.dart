import 'package:dio/dio.dart';

const Duration timeOutDuration = Duration(seconds: 5);

abstract final class DioClient {
  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: "https://api.coinpaprika.com/v1/",
        connectTimeout: timeOutDuration,
        sendTimeout: timeOutDuration,
        receiveTimeout: timeOutDuration,
        contentType: Headers.jsonContentType,
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, RequestInterceptorHandler handler) {
          return handler.next(options);
        },
        onResponse: (Response response, ResponseInterceptorHandler handler) {
          return handler.next(response);
        },
        onError: (DioException error, ErrorInterceptorHandler handler) {
          // Do something with response error.
          // If you want to resolve the request with some custom data,
          // you can resolve a `Response` object using `handler.resolve(response)`.
          print(error.message);
          return handler.next(error);
        },
      ),
    );
    return dio;
  }
}

final dioClient = DioClient.create();
