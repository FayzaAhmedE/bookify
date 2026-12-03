import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/core/router/app_routes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/features/Auth/presentation/view_model/login_cubit/login_cubit.dart';
import 'package:bookify/features/Auth/presentation/views/widgets/custom_elevated_button.dart';
import 'package:bookify/features/Auth/presentation/views/widgets/custom_snack_bar.dart';
import 'package:bookify/features/Auth/presentation/views/widgets/text_form_field_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  String email = '', password = '';
  bool isObsecure = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginCubit, LoginCubitState>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
            CustomSnackBar.showCustomSnackBar(
              context,
              'Signed in successfully!',
              backgroundColor: const Color(0xFF4CA64C),
              icon: Icons.check_circle_outline,
            );
            GoRouter.of(context).go(AppRoutes.homeView);
          } else if (state is LoginFailureState) {
            CustomSnackBar.showCustomSnackBar(
              context,
              state.errMsg,
              backgroundColor: const Color(0xFFD9534F),
              icon: Icons.error_outline,
            );
          }
        },
        builder: (context, state) {
          bool isLoading = state is LoginLoadingState;
          return ModalProgressHUD(
            inAsyncCall: isLoading,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: SingleChildScrollView(
                  child: SizedBox(
                    height: context.screenHeight,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const SizedBox(height: 50),
                        Image.asset('assets/images/logo_white.png', width: 300),
                        TextFormFieldWidget(
                          hint: 'Email',
                          icon: const Icon(Icons.email_outlined),
                          onChanged: (value) {
                            email = value;
                          },
                        ),
                        TextFormFieldWidget(
                          hint: 'Password',
                          obscureText: isObsecure ? true : false,
                          icon: isObsecure
                              ? const Icon(Icons.visibility_off_rounded)
                              : const Icon(Icons.visibility_rounded),
                          onIconPressed: () {
                            setState(() {
                              isObsecure = !isObsecure;
                            });
                          },
                          onChanged: (value) {
                            password = value;
                          },
                        ),
                        AppSizes.gapH30,
                        SizedBox(
                          width: context.screenWidth,
                          child: CustomElevatedButton(
                            text: 'Login',
                            onPressed: () {
                              BlocProvider.of<LoginCubit>(context)
                                  .loginUserCubit(
                                    email: email,
                                    password: password,
                                  );
                            },
                          ),
                        ),
                        AppSizes.gapH20,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account? ",
                              style: AppTextStyles.textStyle16.copyWith(
                                fontFamily: AssetsData.kGTSectraFineFont,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                GoRouter.of(context).go(AppRoutes.signup);
                              },
                              child: Text(
                                "Sign Up",
                                style: AppTextStyles.textStyle16.copyWith(
                                  fontFamily: AssetsData.kGTSectraFineFont,
                                  color: Colors.lightBlueAccent
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
