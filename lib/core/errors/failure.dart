import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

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
class AuthFailure extends Failure {
  const AuthFailure(super.errMsg);

  factory AuthFailure.fromFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return const AuthFailure('Please enter a valid email address.');
      case 'user-disabled':
        return const AuthFailure('This account has been disabled.');
      case 'user-not-found':
        return const AuthFailure('No account found for this email.');
      case 'wrong-password':
        return const AuthFailure('Incorrect password. Please try again.');
      case 'invalid-credential':
        return const AuthFailure('Invalid email or password.');
      case 'email-already-in-use':
        return const AuthFailure('An account already exists with this email.');
      case 'weak-password':
        return const AuthFailure(
          'Password is too weak. Use at least 6 characters.',
        );
      case 'operation-not-allowed':
        return const AuthFailure(
          'Email/password sign-in is currently disabled.',
        );
      case 'too-many-requests':
        return const AuthFailure(
          'Too many attempts. Please wait a moment and try again.',
        );
      case 'network-request-failed':
        return const AuthFailure('No internet connection. Please check your network.');
      default:
        return AuthFailure(
          e.message?.trim().isNotEmpty == true
              ? e.message!
              : 'Authentication failed. Please try again.',
        );
    }
  }
}
