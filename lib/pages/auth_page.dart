import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/gestures.dart';
import '../features/auth/models/auth_model.dart';
import '../features/auth/providers/auth_provider.dart';
import '../features/auth/widgets/forgot_password_form.dart';
import '../features/auth/widgets/login_form.dart';
import '../features/auth/widgets/otp_verification_form.dart';
import '../features/auth/widgets/reset_password_form.dart';
import '../features/auth/widgets/signup_form.dart';

class AuthPage extends ConsumerStatefulWidget {
  const AuthPage({ super.key });

  @override
  ConsumerState<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends ConsumerState<AuthPage> {

  // to track when user tapped back button last time to implement exit app on double tap within 2 seconds

  DateTime? _lastBackPressTime;

  void backToPreviousState(AuthFlow flow, WidgetRef ref) {
    final notifier = ref.read(authProvider.notifier);

    switch(flow) {
      case AuthFlow.login:
        return;

      case AuthFlow.signup:
      case AuthFlow.forgotPassword:
        notifier.goToLogin();
        return;

      case AuthFlow.signupOtp:
        notifier.goToSignup();
        return;

      case AuthFlow.resetOtp:
      case AuthFlow.resetPassword:
        notifier.goToForgotPassword();
    }
  }

  @override
  Widget build(BuildContext context) {
    final authFlow = ref.watch(authProvider).flow;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if(didPop) return;

        // if authState flow is not login then simple back navigation works
        // but if it is login then user can exit app on double tap within 2 seconds

        if(authFlow != AuthFlow.login) {
          backToPreviousState(authFlow, ref);
        }

        final now = DateTime.now();

        if(_lastBackPressTime == null || now.difference(_lastBackPressTime!) > const Duration(seconds: 2)) {
          _lastBackPressTime = now;
          
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              duration: Duration(seconds: 1),
              content: Text(
                'Press back again to exit',
              ),
            ),
          );

          return;
        }
        
        SystemNavigator.pop();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: authFlow == AuthFlow.login
            ? null
            : BackButton(
              color: Colors.black,
              onPressed: () {
                backToPreviousState(authFlow, ref);
              },
          ),
        ),
        body: SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // SizedBox(height: 32,),
                  const Spacer(),

                  // app title
                  const Text(
                    'Digital Vault',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color.fromRGBO(14, 26, 59, 1.0),
                    ),
                  ),

                  // SizedBox(height: 48,),
                  const Spacer(flex: 2,),

                  _buildCurrentTitle(authFlow),

                  const SizedBox(height: 8,),

                  _buildCurrentForm(authFlow),

                  const Spacer(flex: 4,),

                  if(authFlow == AuthFlow.login || authFlow == AuthFlow.signup)
                    _buildCurrentFooter(authFlow),

                  const SizedBox(height: 24,),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          color: Color.fromRGBO(128, 128, 128, 1),
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
    );
  }

  Widget _buildCurrentTitle(AuthFlow flow) {
    switch(flow) {
      case AuthFlow.login:
        return _buildFormTitle('Login to your Account');

      case AuthFlow.signup:
        return _buildFormTitle('Create your Account');

      case AuthFlow.forgotPassword:
        return _buildFormTitle('Forgot your Password');

      case AuthFlow.signupOtp:
      case AuthFlow.resetOtp:
        return _buildFormTitle('Enter OTP');

      case AuthFlow.resetPassword:
        return _buildFormTitle('Reset Password');
    }
  }

  Widget _buildCurrentForm(AuthFlow authFlow) {
    switch(authFlow) {
      case AuthFlow.login:
        return LoginForm();

      case AuthFlow.signup:
        return SignupForm();

      case AuthFlow.forgotPassword:
        return ForgotPasswordForm();

      case AuthFlow.signupOtp:
        return OtpVerificationForm(flow: AuthFlow.signup,);

      case AuthFlow.resetOtp:
        return OtpVerificationForm(flow: AuthFlow.resetPassword,);

      case AuthFlow.resetPassword:
        return ResetPasswordForm();
    }
  }

  Widget _buildCurrentFooter(AuthFlow authFlow) {
    if(authFlow == AuthFlow.login) {
      return _buildFooter(
          "Don't have an account?",
          "Sign up",
          TapGestureRecognizer()..onTap = () {
            ref.read(authProvider.notifier).goToSignup();
          }
      );
    } else {
      return _buildFooter(
          "Already have an account?",
          "Sign in",
          TapGestureRecognizer()..onTap = () {
            ref.read(authProvider.notifier).goToLogin();
          }
      );
    }
  }

  Widget _buildFooter(String question, String answer, GestureRecognizer recognizer) {
    return Text.rich(
      TextSpan(
          text: "$question ",
          style: const TextStyle(
            color: Color.fromRGBO(158, 158, 158, 1),
            fontWeight: FontWeight.w600,
          ),
          children: [
            TextSpan(
                text: answer,
                style: const TextStyle(
                  color: Color.fromRGBO(46, 85, 192, 1.0),
                ),
                recognizer: recognizer
            ),
          ]
      ),
    );
  }
}