part of 'login_cubit.dart';

sealed class LoginCubitState extends Equatable {
  const LoginCubitState();

  @override
  List<Object> get props => [];
}

final class LoginCubitInitial extends LoginCubitState {}

class LoginLoadingState extends LoginCubitState {}

class LoginSuccessState extends LoginCubitState {}

class LoginFailureState extends LoginCubitState {
  final String errMsg;

  const LoginFailureState({required this.errMsg});
}
