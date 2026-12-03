part of 'signup_cubit.dart';

sealed class SignUpCubitState extends Equatable {
  const SignUpCubitState();

  @override
  List<Object> get props => [];
}

final class SignUpCubitInitial extends SignUpCubitState {}

class SignUpLoadingState extends SignUpCubitState {}
class SignUpSuccessState extends SignUpCubitState {}

class SignUpFailureState extends SignUpCubitState {
  final String errMsg;

  const SignUpFailureState({required this.errMsg});
}

