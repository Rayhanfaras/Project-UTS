import 'package:appsmarketplace/core/services/secure_storage.dart';
import 'package:dio/dio.dart';
import '../constants/api_constants.dart';

class DioClient {
  final Dio _dio;
  final SecureStorage _secureStorage = SecureStorage();

  DioClient()
    : _dio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: const Duration(
            milliseconds: ApiConstants.connectTimeout,
          ),
          receiveTimeout: const Duration(
            milliseconds: ApiConstants.receiveTimeout,
          ),
          responseType: ResponseType.json,
        ),
      ) {
    // Menambahkan Interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // 1. Ambil token dari storage sebelum request dikirim
          final token = await _secureStorage.getToken();

          // 2. Jika token ada, tempelkan di Header
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          options.headers['Accept'] = 'application/json';

          return handler.next(options); // Lanjutkan request
        },
        onError: (DioException e, handler) {
          // Di sini nanti bisa ditambahkan logika jika token expired (Error 401)
          return handler.next(e);
        },
      ),
    );
  }

  Dio get dio => _dio;

  static final DioClient instance = DioClient();

  // Method untuk POST request
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    return await _dio.post(path, data: data, queryParameters: queryParameters);
  }

  // Method untuk GET request
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return await _dio.get(path, queryParameters: queryParameters);
  }
}
