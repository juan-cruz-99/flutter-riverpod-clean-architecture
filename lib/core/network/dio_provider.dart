import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'dio_client.dart';

part 'dio_provider.g.dart';

/// Provides the shared [Dio] HTTP client across the application.
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  return DioClient().dio;
}
