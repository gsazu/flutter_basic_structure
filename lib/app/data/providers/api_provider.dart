import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiProvider {
  static String get baseUrl => dotenv.env['BASE_URL']!;

  static final Dio publicDio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Duration(minutes: 1),
      receiveTimeout: Duration(minutes: 1),
      headers: {'User-Agent': '*', 'Accept': 'application/json'},
    ),
  ).._setupLogging();

  static final Dio authDio =
      Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: Duration(minutes: 1),
            receiveTimeout: Duration(minutes: 1),
            headers: {'User-Agent': '*', 'Accept': 'application/json'},
          ),
        )
        .._setupAuth()
        .._setupLogging();
}

extension DioSetup on Dio {
  void _setupAuth() {
    interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('auth_token');

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          return handler.next(e);
        },
      ),
    );
  }

  void _setupLogging() {
    interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        requestHeader: true,
        requestUrl: true,
        responseBody: true,
        responseHeader: true,
        error: true,
      ),
    );
  }
}
