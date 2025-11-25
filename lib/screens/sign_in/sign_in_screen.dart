import 'package:ecommerce_app/router/route_name.dart';
import 'package:ecommerce_app/screens/sign_in/cubit/sign_in_cubit.dart';
import 'package:ecommerce_app/screens/sign_in/cubit/sign_in_state.dart';
import 'package:ecommerce_app/screens/sign_in/widgets/sign_in_form.dart';
import 'package:ecommerce_app/shared/common_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInCubit(),
      child: const _SignInView(),
    );
  }
}

class _SignInView extends StatelessWidget {
  const _SignInView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignInCubit, SignInState>(
      listener: (context, state) {
        if (state.isLoading) {
          CommonDialogs.showLoadingDialog(context);
        } else {
          CommonDialogs.hideLoadingDialog(context);
          if (state.apiErrorMessage.isNotEmpty) {
            CommonDialogs.showErrorDialog(
              context: context,
              message: state.apiErrorMessage,
              onTap: () => context.read<SignInCubit>().clearErrorMessage(),
            );
          }
          if (state.isSuccess) {
            context.go(RouteName.dashboard);
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              children: [
                SizedBox(height: 60.h),
                const SignInForm(),
                SizedBox(height: 20.h),
                // Create Account Link
                Center(
                  child: GestureDetector(
                    onTap: () {
                      context.pushNamed(RouteName.createAccount);
                    },
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an Account ? ",
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14.sp,
                        ),
                        children: [
                          TextSpan(
                            text: 'Create One',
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
                SizedBox(height: 40.h),
              ],
            ),
          ),
        );
      },
    );
  }
}
