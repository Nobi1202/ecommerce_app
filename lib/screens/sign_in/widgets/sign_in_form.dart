import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../cubit/sign_in_cubit.dart';
import '../cubit/sign_in_state.dart';
import 'custom_button.dart';
import 'custom_text_field.dart';
import 'social_sign_in_button.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInCubit, SignInState>(
      listener: (context, state) {
        if (state.apiErrorMessage.isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.apiErrorMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'Sign in',
              style: TextStyle(
                fontSize: 32.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 32.h),

            // Email Field
            CustomTextField(
              hintText: 'Email Address',
              controller: _emailController,
              onChanged: context.read<SignInCubit>().updateEmail,
              isValid: state.isEmailValid || _emailController.text.isEmpty,
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 16.h),

            // Password Field
            CustomTextField(
              hintText: 'Password',
              controller: _passwordController,
              onChanged: context.read<SignInCubit>().updatePassword,
              obscureText: !_isPasswordVisible,
              isValid:
                  state.isPasswordValid || _passwordController.text.isEmpty,
            ),
            SizedBox(height: 24.h),

            // Continue Button
            CustomButton(
              text: 'Continue',
              onPressed: () => context.read<SignInCubit>().signInWithEmail(
                email: _emailController.text,
                password: _passwordController.text,
              ),
              isLoading: state.isLoading,
            ),
            SizedBox(height: 16.h),

            // Forgot Password Link
            Center(
              child: GestureDetector(
                onTap: context.read<SignInCubit>().resetPassword,
                child: RichText(
                  text: TextSpan(
                    text: 'Forgot Password ? ',
                    style: TextStyle(color: Colors.grey[600], fontSize: 14.sp),
                    children: [
                      TextSpan(
                        text: 'Reset',
                        style: TextStyle(
                          color: const Color(0xFF8B5CF6),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 32.h),

            // Social Sign-in Buttons
            SocialSignInButton(
              text: 'Continue With Apple',
              icon: const Icon(Icons.apple, color: Colors.black, size: 20),
              onPressed: context.read<SignInCubit>().signInWithApple,
              isLoading: state.isLoading,
            ),
            SizedBox(height: 12.h),

            SocialSignInButton(
              text: 'Continue With Google',
              icon: Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://developers.google.com/identity/images/g-logo.png',
                    ),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              onPressed: context.read<SignInCubit>().signInWithGoogle,
              isLoading: state.isLoading,
            ),
            SizedBox(height: 12.h),

            SocialSignInButton(
              text: 'Continue With Facebook',
              icon: const Icon(
                Icons.facebook,
                color: Color(0xFF1877F2),
                size: 20,
              ),
              onPressed: context.read<SignInCubit>().signInWithFacebook,
              isLoading: state.isLoading,
            ),
          ],
        );
      },
    );
  }
}
