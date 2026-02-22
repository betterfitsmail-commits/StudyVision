import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_logger.dart';
import 'constants.dart';

/// Provider for the authenticated Dio client.
final dioClientProvider = Provider<DioClient>((ref) {
  return DioClient(ref.watch(appLoggerProvider));
});

class DioClient {
  final AppLogger _logger;
  late final Dio _dio;

  DioClient(this._logger) {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.functionsBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Attach Firebase ID token to every request
          try {
            final user = FirebaseAuth.instance.currentUser;
            if (user != null) {
              final token = await user.getIdToken();
              options.headers['Authorization'] = 'Bearer $token';
            }
          } catch (e) {
            _logger.error('Failed to get ID token: $e');
          }
           handler.next(options); // Always proceed, even if token fails (might be public EP)
        },
        onError: (DioException e, handler) {
           _logger.error(
            'API Error: ${e.response?.statusCode} ${e.response?.statusMessage} - ${e.response?.data}',
          );
          handler.next(e);
        },
      ),
    );
     if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (o) => debugPrint(o.toString()),
      ));
    }
  }

  Dio get dio => _dio;
}
