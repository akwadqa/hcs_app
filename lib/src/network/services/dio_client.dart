import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hcs/src/constants/services_urls.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'dio_remote_interceptor.dart';
import 'network_service.dart';

part 'dio_client.g.dart';

const Duration _requestTimeout = Duration(seconds: 120);
const int _loggerMaxWidth = 90;

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ServicesUrls.baseUrl,
      connectTimeout: _requestTimeout,
      receiveTimeout: _requestTimeout,
      sendTimeout: _requestTimeout,
    ),
  );

  dio.interceptors.add(RemoteInterceptor(ref));
  if (kDebugMode) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: _loggerMaxWidth,
      ),
    );
  }
  return dio;
}

@Riverpod(keepAlive: true)
NetworkService networkService(Ref ref) =>
    DioNetworkService(ref.watch(dioProvider));
