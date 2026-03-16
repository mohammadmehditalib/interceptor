// ...existing code...
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthInterceptor extends Interceptor {
  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // skip auth for login/register endpoints
    if (options.path.contains('/login') || options.path.contains('/register')) {
      return handler.next(options);
    }
    final token = await getToken();
    if (token != null && token.isNotEmpty) {
      options.headers["Authorization"] = "Bearer $token";
    } else {
      // debug hint: print(options.headers);
    }
    handler.next(options);
  }

  @override
  Future<void> onError(DioError err, ErrorInterceptorHandler handler) async {
    // avoid retrying requests that already were retried
    final alreadyRetried = err.requestOptions.extra['retried'] == true;
    if (err.response?.statusCode == 401 && !alreadyRetried) {
      final newToken = await refreshToken();
      if (newToken == null || newToken.isEmpty) {
        return handler.next(err); // nothing to do
      }
      // mark as retried to prevent loops
      final opts = err.requestOptions;
      opts.extra = Map.from(opts.extra)..['retried'] = true;
      opts.headers["Authorization"] = "Bearer $newToken";
      // retry with a fresh Dio instance (no interceptors)
      final response = await Dio().fetch(opts);
      return handler.resolve(response);
    }

    handler.next(err);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<String?> refreshToken() async {
    // implement calling refresh endpoint, save token to SharedPreferences and return it
    // return null for now until implemented
    return null;
  }
}
// ...existing code...