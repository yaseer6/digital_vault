import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_vault/features/auth/models/auth_model.dart';
import 'package:digital_vault/features/auth/services/auth_service.dart';

import '../../../core/errors/auth_failure.dart';

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    isSignedIn();

    return AuthState(
      requestStatus: RequestStatus.idle,
      flow: AuthFlow.login,
      authStatus: AuthStatus.loading,
      failure: null
    );
  }

  Future<void> isSignedIn() async {
    try {
      final response = await AuthService().isSignedIn();

      if(response) {
        state = state.copyWith(authStatus: AuthStatus.authenticated, requestStatus: RequestStatus.success);
      } else {
        state = state.copyWith(authStatus: AuthStatus.unauthenticated, requestStatus: RequestStatus.success);
      }
    } catch (e) {
      state = state.copyWith(authStatus: AuthStatus.unauthenticated, requestStatus: RequestStatus.error, failure: AuthFailure(type: AuthFailureType.sessionError, message: 'Session invalid'));
    }
  }

  void login({
    required String email,
    required String password
  }) async {
    try {
      state = state.copyWith(requestStatus: RequestStatus.loading, failure: null);

      await AuthService().signIn(email: email, password: password);
      // await AuthService().signOut();

      state = state.copyWith(authStatus: AuthStatus.authenticated, requestStatus: RequestStatus.success);

    } on AuthFailure catch (e) {
      state = state.copyWith(requestStatus: RequestStatus.error, failure: e);
    }
  }

  Future<void> logout() async {
    try {
      await AuthService().signOut();

      state = state.copyWith(authStatus: AuthStatus.unauthenticated, requestStatus: RequestStatus.success);

    } on AuthFailure catch (e) {
      state = state.copyWith(requestStatus: RequestStatus.error, failure: e);
    }
  }

  late final String email1;

  void signup({
    required String name,
    required String email,
    required String password
  }) async {
    try {
      state = state.copyWith(requestStatus: RequestStatus.loading, failure: null);
      email1 = email;
      await AuthService().signUp(email: email, password: password, name: name);

      state = state.copyWith(requestStatus: RequestStatus.success, flow: AuthFlow.signupOtp);


    } on AuthFailure catch (e) {
      state = state.copyWith(requestStatus: RequestStatus.error, failure: e);
    }
  }

  void submitSignupOtp({
    required String otp,
  }) async {
    try {
      state = state.copyWith(requestStatus: RequestStatus.loading, failure: null);

      await AuthService().confirmSignUp(email: email1, otp: otp);

      state = state.copyWith(requestStatus: RequestStatus.success, authStatus: AuthStatus.authenticated, flow: AuthFlow.login);

    } on AuthFailure catch (e) {
      state = state.copyWith(requestStatus: RequestStatus.error, failure: e);
    }
  }

  void submitResetOtp({
    required String otp,
  }) async {
    try {
      state = state.copyWith(requestStatus: RequestStatus.loading, failure: null);

      await AuthService().submitResetOtp(otp: otp);


    } on AuthFailure catch (e) {
      state = state.copyWith(requestStatus: RequestStatus.error, failure: e);
    }
  }



  void forgotPassword({
    required String email,
  }) async {
    try {
      state = state.copyWith(requestStatus: RequestStatus.loading, failure: null);

      await AuthService().forgotPassword(email: email);


    } on AuthFailure catch (e) {
      state = state.copyWith(requestStatus: RequestStatus.error, failure: e);
    }
  }

  void resetPassword({
    required String password
  }) async {
    try {
      state = state.copyWith(requestStatus: RequestStatus.loading, failure: null);

      final response = await AuthService().resetPassword(password: password);

      if(response) {
        state = state.copyWith(requestStatus: RequestStatus.success, authStatus: AuthStatus.authenticated, flow: AuthFlow.login);
      } else {
        state = state.copyWith(requestStatus: RequestStatus.success, authStatus: AuthStatus.unauthenticated);
      }
    } on AuthFailure catch (e) {
      state = state.copyWith(requestStatus: RequestStatus.error, failure: e);
    }
  }

  void goToLogin() {
    state = state.copyWith(flow: AuthFlow.login);
  }

  void goToSignup() {
    state = state.copyWith(flow: AuthFlow.signup);
  }

  void goToSignupOtp() {
    state = state.copyWith(flow: AuthFlow.signupOtp);
  }

  void goToResetOtp() {
    state = state.copyWith(flow: AuthFlow.resetOtp);
  }

  void goToForgotPassword() {
    state = state.copyWith(flow: AuthFlow.forgotPassword);
  }

  void goToResetPassword() {
    state = state.copyWith(flow: AuthFlow.resetPassword);
  }
}