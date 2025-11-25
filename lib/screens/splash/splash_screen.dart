import 'package:ecommerce_app/router/route_name.dart';
import 'package:ecommerce_app/screens/splash/cubit/splash_cubit.dart';
import 'package:ecommerce_app/screens/splash/cubit/splash_state.dart';
import 'package:ecommerce_app/shared/common_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit()..checkIfUserIsLoggedIn(),
      child: const _SplashScreenView(),
    );
  }
}

class _SplashScreenView extends StatefulWidget {
  const _SplashScreenView();

  @override
  State<_SplashScreenView> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<_SplashScreenView> {
  @override
  void initState() {
    super.initState();
    _navigateToSignIn();
  }

  void _navigateToSignIn() {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        context.go(RouteName.signIn);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state.isLoading) {
          CommonDialogs.showLoadingDialog(context);
        } else {
          CommonDialogs.hideLoadingDialog(context);
          if (state.apiErrorMessage.isNotEmpty) {
            CommonDialogs.showErrorDialog(
              context: context,
              message: state.apiErrorMessage,
              onTap: () => context.read<SplashCubit>().clearErrorMessage(),
            );
          }
          if (state.isSuccess) {
            context.go(RouteName.dashboard);
          } else {
            context.go(RouteName.signIn);
          }
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF8B5CF6), // Purple background
        body: Center(
          child: Text(
            'Clot',
            style: TextStyle(
              fontSize: 48.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
