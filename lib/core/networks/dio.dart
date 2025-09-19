import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:novo_website/core/constants/api_constants.dart';
import 'dart:convert';

import '../constants/prefs.dart';
import '../utils/navigation_service.dart';

class DioClient {
  final Dio _dioWithToken;
  final Dio _dioWithoutToken;
  final SharedPreferencesService sharedPreferencesService =
      SharedPreferencesService();
  final NavigationService navigationService;

  DioClient(this._dioWithToken, this.navigationService)
      : _dioWithoutToken = Dio(_dioWithToken.options) {
    _initializeInterceptors();
  }

  void _initializeInterceptors() {
    _dioWithToken.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async =>
          _onRequestWithToken(options, handler),
      onError: (DioException e, handler) => _onError(e, handler),
    ));

    // Interceptor for Dio instance without token
    _dioWithoutToken.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async =>
          _onRequestWithoutToken(options, handler),
      onError: (DioException e, handler) => _onError(e, handler),
    ));
  }

  Future<void> _onRequestWithToken(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final url = options.uri.toString();
    final checksum = base64Encode(utf8.encode(url));
    options.headers["x-api-checksum"] = checksum;

    final accessToken = await sharedPreferencesService.getAccessToken();
    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers["x-access-token"] = accessToken;
      handler.next(options);
    } else {
      _handleUnauthorized();
      handler.reject(
          DioException(requestOptions: options, error: 'No access token'));
    }
  }

  Future<void> _onRequestWithoutToken(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final url = options.uri.toString();
    final checksum = base64Encode(utf8.encode(url));
    options.headers["x-api-checksum"] = checksum;
    // options.headers["x-access-token"] = ApiConstants.developerAccessToken;
    handler.next(options);
  }

  Future<void> _onError(DioException e, ErrorInterceptorHandler handler) async {
    if (e.response?.statusCode == 401) {
      // Attempt to refresh the token
      final isRefreshed = await _refreshToken();
      if (isRefreshed) {
        final response = await _retryRequest(e.requestOptions);
        handler.resolve(response);
      } else {
        _handleUnauthorized();
        handler.reject(e);
      }
    } else {
      handler.next(e);
    }
  }

  Future<bool> _refreshToken() async {
    try {
      final accessToken = await sharedPreferencesService.getAccessToken();
      final refreshToken = await sharedPreferencesService.getRefreshToken();

      if (accessToken == null ||
          accessToken.isEmpty ||
          refreshToken == null ||
          refreshToken.isEmpty) {
        return false;
      }
      const refreshUrl = ApiConstants.refreshTokenEndpoint;
      final checksum = base64Encode(utf8.encode(refreshUrl));
      final response = await _dioWithoutToken.post(
        refreshUrl,
        options: Options(
          headers: {
            'x-api-checksum': checksum,
            'Content-Type': 'application/x-www-form-urlencoded',
          },
          contentType: Headers.formUrlEncodedContentType,
        ),
        data: {
          'token': accessToken,
          'refreshtoken': refreshToken,
        },
      );

      if (response.statusCode == 200) {
        // Assuming the response contains new tokens
        final newAccessToken = response.data['accessToken'];
        final newRefreshToken = response.data['refreshToken'];

        // Save the new tokens in shared preferences
        await sharedPreferencesService.saveAccessToken(newAccessToken);
        await sharedPreferencesService.saveRefreshToken(newRefreshToken);

        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  Future<Response<dynamic>> _retryRequest(RequestOptions requestOptions) async {
    final accessToken = await sharedPreferencesService.getAccessToken();
    requestOptions.headers["x-access-token"] = accessToken;
    return _dioWithToken.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: Options(
        method: requestOptions.method,
        headers: requestOptions.headers,
      ),
    );
  }

  void _handleUnauthorized() {
    sharedPreferencesService.logout();
    navigationService.navigateToAndRemoveUntil('/login');

    final context = navigationService.navigatorKey.currentContext;
    if (context != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Session expired. Please log in again.')),
      );
    }
  }

  Dio get dio => _dioWithToken;

  Dio get dioWithoutToken => _dioWithoutToken;
}
