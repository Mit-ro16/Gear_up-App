import 'package:dio/dio.dart';
import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/api_interceptor.dart';
import 'package:garage_spare_parts_application/core/network/error_handler.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';

class DioClient {

  DioClient()
    : dio = Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: const Duration(seconds: 20),
          receiveTimeout: const Duration(seconds: 20),
          headers: {"Content-Type": "application/json"},
        ),
      ) {
    dio.interceptors.add(AppInterceptor());
  }
  final Dio dio;

  Future<Either<Failure, dynamic>> getRequest(
    String endpoint, {
    Map<String, dynamic>? query,
  }) async {
    try {
      final response = await dio.get(
        endpoint,
        queryParameters: query,
        options: Options(validateStatus: (status) => true),
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(ErrorHandler.handle(e));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  Future<Either<Failure, dynamic>> postRequest(
    String endpoint, {
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await dio.post(
        endpoint,
        data: data,
        options: Options(validateStatus: (status) => true),
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(ErrorHandler.handle(e));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  Future<Either<Failure, dynamic>> putRequest(
    String endpoint, {
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await dio.put(
        endpoint,
        data: data,
        options: Options(validateStatus: (status) => true),
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(ErrorHandler.handle(e));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }

  Future<Either<Failure, dynamic>> deleteRequest(
    String endpoint, {
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await dio.delete(
        endpoint,
        data: data,
        options: Options(validateStatus: (status) => true),
      );
      return Right(response.data);
    } on DioException catch (e) {
      return Left(ErrorHandler.handle(e));
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
