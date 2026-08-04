import 'package:dio/dio.dart';
import 'package:gestop/app/core/exceptions/rest_exception.dart';
import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';

class ErrorHandler {
  static RestException handleDioException(
    DioException e,
    String? customMessage, {
    bool isLogin = false,
  }) {
    final statusCode = e.response?.statusCode ?? 500;

    switch (statusCode) {
      case 422:
        return RestException(
          message: customMessage ?? TextConstant.errorServerMessage,
          statusCode: statusCode,
        );

      case 401:
        return RestException(
          message: isLogin
              ? (customMessage ?? TextConstant.errorServerMessage)
              : TextConstant.errorSessionLoginMessage,
          statusCode: statusCode,
        );

      case 403:
        return RestException(
          message: TextConstant.errorForbiddenMessage,
          statusCode: statusCode,
        );

      default:
        return RestException(
          message: TextConstant.errorServerMessage,
          statusCode: statusCode,
        );
    }
  }
}
