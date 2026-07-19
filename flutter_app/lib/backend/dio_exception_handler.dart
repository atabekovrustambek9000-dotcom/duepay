import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'app_error.dart';

class DioExceptionHandler {
  static AppError handle(DioException e) {
    final response = e.response;
    int? statusCode = response?.statusCode;
    String message = _mapMessage(e, response);
    String? errorCode = _extractErrorCode(response);

    return AppError(message: message, statusCode: statusCode, code: errorCode);
  }

  /// Maps Dio error types and response messages to user-friendly messages.
  static String _mapMessage(DioException e, Response? response) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return 'Connection timed out. Please check your internet connection.';
      case DioExceptionType.badResponse:
        return _handleBadResponse(response);
      case DioExceptionType.cancel:
        return 'The request was cancelled.';
      case DioExceptionType.unknown:
        return 'Unable to connect to the server. Please check your internet.';
      default:
        return 'Unexpected error occurred. Please try again.';
    }
  }

  /// Extracts and formats server-side messages.
  static String _handleBadResponse(Response? response) {
    if (response == null) return 'No response from the server.';

    if (kDebugMode) {
      developer.log(
        '❌ Dio Error Response (${response.statusCode}): ${response.data}',
        name: 'DioClient',
      );
    }

    final data = response.data;
    String message = 'Unexpected error from server.';
    if (data is Map<String, dynamic>) {
      message = data['message'] ?? data['error'] ?? message;
    }

    switch (response.statusCode) {
      case 400:
        return message.isNotEmpty ? message : 'Bad Request.';
      case 401:
        return message.isNotEmpty
            ? message
            : 'Authentication failed. Please log in again.';
      case 403:
        return 'You do not have permission to perform this action.';
      case 404:
        return 'Requested resource not found.';
      case 409:
        return 'Conflict detected. Please try again.';
      case 422:
        return message.isNotEmpty
            ? message
            : 'Validation failed. Please check your input.';
      case 500:
      case 502:
      case 503:
        return 'Server error. Please try again later.';
      default:
        return message;
    }
  }

  /// Extracts error code if available from API.
  static String? _extractErrorCode(Response? response) {
    if (response?.data is Map<String, dynamic>) {
      return response?.data['code'];
    }
    return null;
  }
}
