import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_service.dart';

final apiProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(baseUrl: 'http://10.0.2.2:4000'));
  // Add interceptors later to attach JWT from authProvider
  return dio;
});
