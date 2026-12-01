import 'package:dio/dio.dart';

abstract class Failure {
  final String errMsg;

  const Failure(this.errMsg);
}

class ServerFailure extends Failure {
  ServerFailure(super.errMsg);

  factory ServerFailure.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure('Connection Time Out With Api Server');
      case DioExceptionType.sendTimeout:
        return ServerFailure('Send Time Out With Api Server');
      case DioExceptionType.receiveTimeout:
        return ServerFailure('Receive Time Out With Api Server');
      case DioExceptionType.badCertificate:
        return ServerFailure('Bad Certificate With Api Server');
      case DioExceptionType.cancel:
        return ServerFailure('Request to ApiServer was Canceled');
      case DioExceptionType.connectionError:
        return ServerFailure('No Internet Connection');
      case DioExceptionType.transformTimeout:
        return ServerFailure('Transform Time Out With Api Server');
      case DioExceptionType.unknown:
        return ServerFailure('Unexpected Error, Please Try Again!');
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioException.response!.statusCode,
          dioException.response!.data,
        );
    }
  }

  factory ServerFailure.fromResponse(int? statusCode, dynamic response) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(
        response is Map && response['error'] != null
            ? response['error'].toString()
            : 'Authentication or Request Error ($statusCode)',
      );
    } else if (statusCode == 404) {
      return ServerFailure('Your Request Not Found, Please Try Later!');
    } else if (statusCode == 429) {
      return ServerFailure('Too Many Requests, Please Slow Down!');
    } else if (statusCode == 500) {
      return ServerFailure('Internal Server Error, Please Try Later!');
    } else {
      return ServerFailure('Oops There Was an Error, Please Try Again!');
    }
  }
}
