import 'package:dio/dio.dart';
import 'package:garage_spare_parts_application/core/constants/string_constants.dart';
import 'failure.dart';

class ErrorHandler {
  static Failure handle(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return Failure(message: StringConstants.timeOutMessage);
      case DioExceptionType.receiveTimeout:
        return Failure(message: StringConstants.recieveTimeoutMessage);
      case DioExceptionType.sendTimeout:
        return Failure(message: StringConstants.sendTimeoutMessage);
      case DioExceptionType.badResponse:
        return Failure(
          message: e.response?.data[StringConstants.message] ?? StringConstants.badResponse,
         
        );
      case DioExceptionType.cancel:
        return Failure(message: StringConstants.cancelMessage);
      case DioExceptionType.unknown:
        return Failure(message: StringConstants.networkMessage);
      default:
        return Failure(message: StringConstants.defaultMessage);
    }
  }
}
