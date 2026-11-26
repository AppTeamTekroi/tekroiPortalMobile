import 'dart:io';

import 'package:get/get.dart';

import '../services/storage_service.dart';

class ApiHelper {
  static Map<String, String> getHeaders() {
    return {
      HttpHeaders.contentTypeHeader: 'application/json',
      HttpHeaders.acceptHeader: 'application/json',
      ..._authorizationHeader(),
    };
  }

  /// Multipart must not set Content-Type; boundary is set by the client.
  static Map<String, String> getMultipartHeaders() {
    return {
      HttpHeaders.acceptHeader: 'application/json',
      ..._authorizationHeader(),
    };
  }

  /// This host drops the Authorization header before PHP sees it.
  /// The API accepts the same login token as a `token` query parameter.
  static Uri withToken(Uri uri) {
    final token = _rawToken;
    if (token == null) return uri;
    final params = Map<String, String>.from(uri.queryParameters);
    params['token'] = token;
    return uri.replace(queryParameters: params);
  }

  static Map<String, String> _authorizationHeader() {
    final token = _rawToken;
    if (token == null) return {};
    return {HttpHeaders.authorizationHeader: 'Bearer $token'};
  }

  static String? get _rawToken {
    if (!Get.isRegistered<StorageService>()) return null;
    var token = Get.find<StorageService>().accessToken?.trim();
    if (token == null || token.isEmpty) return null;
    if (token.toLowerCase().startsWith('bearer ')) {
      token = token.substring(7).trim();
    }
    return token.isEmpty ? null : token;
  }
}
