import 'package:bloc/bloc.dart';
import 'package:bookify/features/Auth/data/repos/auth_repo.dart';
import 'package:equatable/equatable.dart';

part 'login_cubit_state.dart';

class LoginCubit extends Cubit<LoginCubitState> {
  LoginCubit({required this.authRepo}) : super(LoginCubitInitial());

  final AuthRepo authRepo;

  Future<void> loginUserCubit({
    required String email,
    required String password,
  }) async {
    if (isClosed) return;
    emit(LoginLoadingState());

    var result  = await authRepo.loginUser(email: email, password: password);

    result .fold(
      (failure) {
        if (isClosed) return;
        emit(LoginFailureState(errMsg: failure.errMsg));
      },
      (_) {
        if (isClosed) return;
        emit(LoginSuccessState());
      },
    );
  }
}
