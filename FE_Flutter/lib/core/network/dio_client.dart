import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../storage/token_storage.dart';
import 'api_exception.dart';

class DioClient {
  static final DioClient _instance = DioClient._internal();
  factory DioClient() => _instance;

  late final Dio dio;

  DioClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 20),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await TokenStorage.getAccessToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );
  }

  ApiException parseError(Object error) {
    if (error is ApiException) return error;

    if (error is DioException) {
      final responseData = error.response?.data;
      if (responseData is Map<String, dynamic>) {
        return ApiException(
          message: responseData['message']?.toString() ?? 'Đã xảy ra lỗi từ máy chủ.',
          statusCode: error.response?.statusCode,
          errorCode: responseData['errorCode']?.toString(),
        );
      }

      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          return ApiException(
            message: 'Kết nối máy chủ quá thời gian. Vui lòng kiểm tra mạng.',
            errorCode: 'TIMEOUT',
          );
        case DioExceptionType.connectionError:
          return ApiException(
            message:
                'Không thể kết nối tới máy chủ (${ApiConstants.baseUrl}). Hãy đảm bảo Backend đang chạy.',
            errorCode: 'CONNECTION_ERROR',
          );
        default:
          return ApiException(
            message: error.message ?? 'Lỗi kết nối không xác định.',
            statusCode: error.response?.statusCode,
          );
      }
    }

    return ApiException(message: error.toString());
  }

  dynamic extractData(Response response) {
    final body = response.data;
    if (body is Map<String, dynamic>) {
      if (body['success'] == false) {
        throw ApiException(
          message: body['message']?.toString() ?? 'Yêu cầu thất bại.',
          statusCode: response.statusCode,
          errorCode: body['errorCode']?.toString(),
        );
      }
      return body['data'];
    }
    return body;
  }
}
