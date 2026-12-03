import 'package:bookify/core/constants/app_sizes.dart';
import 'package:bookify/core/constants/assets_data.dart';
import 'package:bookify/core/router/app_routes.dart';
import 'package:bookify/core/theme/app_text_styles.dart';
import 'package:bookify/core/utils/extensions.dart';
import 'package:bookify/features/Auth/presentation/view_model/signup_cubit/signup_cubit.dart';
import 'package:bookify/features/Auth/presentation/views/widgets/custom_elevated_button.dart';
import 'package:bookify/features/Auth/presentation/views/widgets/custom_snack_bar.dart';
import 'package:bookify/features/Auth/presentation/views/widgets/text_form_field_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  late String email, password, name, phoneNumber;
  bool isObsecure = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<SignupCubit, SignUpCubitState>(
        listener: (context, state) {
          if (state is SignUpSuccessState) {
            CustomSnackBar.showCustomSnackBar(
              context,
              'Signed in successfully!',
              backgroundColor: const Color(0xFF4CA64C),
              icon: Icons.check_circle_outline,
            );
            GoRouter.of(context).go(AppRoutes.homeView);
          } else if (state is SignUpFailureState) {
            CustomSnackBar.showCustomSnackBar(
              context,
              state.errMsg,
              backgroundColor: const Color(0xFFD9534F),
              icon: Icons.error_outline,
            );
          }
        },
        builder: (context, state) {
          bool isLoading = state is SignUpLoadingState;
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
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset(
                            'assets/images/logo_white.png',
                            width: 300,
                          ),
                          TextFormFieldWidget(
                            hint: 'Name',
                            icon: const Icon(Icons.person_outline_rounded),
                            onChanged: (value) {
                              name = value;
                            },
                          ),
                          TextFormFieldWidget(
                            hint: 'phone number',
                            icon: const Icon(Icons.phone),
                            textInputType: TextInputType.phone,
                            onChanged: (value) {
                              phoneNumber = value;
                            },
                          ),
                          TextFormFieldWidget(
                            hint: 'Email',
                            icon: const Icon(Icons.email_outlined),
                            onChanged: (value) {
                              email = value;
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              if (!value.contains('@') ||
                                  !value.contains('.')) {
                                return 'Please enter a valid email';
                              }
                              return null;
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
                            validator: (value) {
                              if (value == null || value.length < 6) {
                                return 'Password must be at least 6 characters';
                              }
                              return null;
                            },
                          ),
                          AppSizes.gapH30,
                          SizedBox(
                            width: context.screenWidth,
                            child: CustomElevatedButton(
                              text: 'Sign UP',
                              onPressed: () {
                                BlocProvider.of<SignupCubit>(context)
                                    .signUpNewUser(
                                      email: email,
                                      password: password,
                                      name: name,
                                      phoneNumber: phoneNumber,
                                    );
                              },
                            ),
                          ),
                          AppSizes.gapH20,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Already have an account? ",
                                style: AppTextStyles.textStyle16.copyWith(
                                  fontFamily: AssetsData.kGTSectraFineFont,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  GoRouter.of(context).go(AppRoutes.login);
                                },
                                child: Text(
                                  "Login",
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
            ),
          );
        },
      ),
    );
  }
}
