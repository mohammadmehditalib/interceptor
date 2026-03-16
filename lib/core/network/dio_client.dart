import 'package:dio/dio.dart';
import 'package:interceptors/core/network/auth_interceptor.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DioClient {
  final Dio dio = Dio();

  DioClient() {
    dio.options.baseUrl = "https://reqres.in/api";   
    dio.interceptors.add(AuthInterceptor());
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await dio.post('/login', data: {
        'email': email,
        'password': password,
      });
       final token = response.data['token'] as String?;
      if (token != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', token);
      }
      return response.data as Map<String, dynamic>;
    } on DioError catch (e) {
      // hint: handle e.response / e.message and rethrow or wrap into app-specific error
      rethrow;
    }
  }
   Future<Map<String, dynamic>> createUser(String name, String job) async {
    try {
      final response = await dio.post('/users', data: {
        'name': name,
        'job': job,
      });
      // hint: map response.data into a model or return the map
      return response.data as Map<String, dynamic>;
    } on DioError catch (e) {
      // hint: handle errors
rethrow;
    }
  }
}










