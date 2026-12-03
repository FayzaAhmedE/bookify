import 'package:bookify/core/errors/failure.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepo {
  Future<Either<Failure, void>> loginUser({
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> signUpNewUser({
    required String name,
    required String phoneNumber,
    required String email,
    required String password,
  });
}
