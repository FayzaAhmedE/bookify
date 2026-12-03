import 'package:bloc/bloc.dart';
import 'package:bookify/features/Auth/data/repos/auth_repo.dart';
import 'package:equatable/equatable.dart';

part 'auth_cubit_state.dart';

class SignupCubit extends Cubit<SignUpCubitState> {
  SignupCubit({required this.authRepo}) : super(SignUpCubitInitial());
  final AuthRepo authRepo;

  Future<void> signUpNewUser({
    required String email,
    required String password,
    required String name,
    required String phoneNumber,
  }) async {
    if (isClosed) return;
    emit(SignUpLoadingState());

    var result = await authRepo.signUpNewUser(
      name: name,
      phoneNumber: phoneNumber,
      email: email,
      password: password,
    );

    result.fold(
      (failure) {
        if (isClosed) return;
        emit(SignUpFailureState(errMsg: failure.errMsg));
      },
      (_) {
        if (isClosed) return;
        emit(SignUpSuccessState());
      },
    );
  }
}
