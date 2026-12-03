import 'package:bookify/core/errors/failure.dart';
import 'package:bookify/features/Auth/data/repos/auth_repo.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepoImplementation implements AuthRepo {
  @override
  Future<Either<Failure, void>> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      return right(null);
    } on FirebaseAuthException catch (e) {
      return left(AuthFailure.fromFirebaseAuthException(e));
    } catch (e) {
      return left(
        const AuthFailure(
          'Unexpected error occurred. Please try again.',
        ),
      );
    }
  }

  @override
  Future<Either<Failure, void>> signUpNewUser({
    required String name,
    required String phoneNumber,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      await FirebaseFirestore.instance
          .collection('users')
          .doc(credential.user!.uid)
          .set({
        'name': name,
        'email': email.trim(),
        'phone': phoneNumber,
        'createdAt': DateTime.now(),
      });

      return right(null);
    } on FirebaseAuthException catch (e) {
      return left(AuthFailure.fromFirebaseAuthException(e));
    } catch (e) {
      return left(
        const AuthFailure(
          'Unexpected error occurred. Please try again.',
        ),
      );
    }
  }
}