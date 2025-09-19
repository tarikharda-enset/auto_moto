import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

typedef TokenPair = ({String accessToken, String refreshToken});

class AuthInterceptor extends QueuedInterceptor {
  final Dio dio;
  final GetStorage storage;

  AuthInterceptor({required this.dio, required this.storage});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken = await storage.read("accessToken");
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      try {
        final newTokens = await _refreshTokens();
        // Update stored tokens
        await storage.write('accessToken', newTokens.accessToken);
        await storage.write('refreshToken', newTokens.refreshToken);
        // Retry the original request with the new token
        err.requestOptions.headers['Authorization'] =
            'Bearer ${newTokens.accessToken}';
        final response = await dio.fetch(err.requestOptions);
        handler.resolve(response);
      } catch (e) {
        // Handle refresh failure, e.g., log out user
        handler.reject(err); // Or a custom RevokeTokenException
      }
    } else {
      super.onError(err, handler);
    }
  }

  Future<TokenPair> _refreshTokens() async {
    // Implement logic to send refresh token to server and get new tokens
    // This would typically involve a separate Dio instance or a dedicated service
    // For example:
    // final refreshToken = await secureStorage.read(key: 'refreshToken');
    // final response = await dio.post('/refresh-token', data: {'refreshToken': refreshToken});
    // return TokenPair(accessToken: response.data['accessToken'], refreshToken: response.data['refreshToken']);
    throw UnimplementedError('Refresh token logic not implemented');
  }
}
