import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import '../../../core/errors/auth_failure.dart';
import 'package:amplify_flutter/amplify_flutter.dart';

class AuthService {

  void _mapAndThrowError(Object error) {

    if(error is SocketException) {
      if (error.message.contains('Failed host lookup')) {
        throw const AuthFailure(
          type: AuthFailureType.dnsFailure,
          message: 'Check your internet connection',
        );
      }

      throw const AuthFailure(
          type: AuthFailureType.noInternet,
          message: 'No internet connection'
      );
    }

    if(error is TimeoutException) {
      throw const AuthFailure(
        type: AuthFailureType.timeout,
        message: 'Request timed out',
      );
    }

    if(error is HandshakeException) {
      throw const AuthFailure(
        type: AuthFailureType.timeout,
        message: 'Request failed',
      );
    }

    if(error is AuthFailure) {
      throw error;
    }


    throw AuthFailure(type: AuthFailureType.unknown, message: 'Something went wrong');
  }

  Future<bool> isSignedIn() async {
    final session = await Amplify.Auth.fetchAuthSession();
    return session.isSignedIn;
  }

  // login --> cognito --> success --> app
  Future<void> signIn({
    required String email,
    required String password
  }) async {
    try {

      await Amplify.Auth.signIn(
        username: email,
        password: password,
      );

      debugPrint('User logged in');

      // throw SocketException('No internet connection');

      // if(email != 'abc@gmail.com') {
      //   throw AuthFailure(type: AuthFailureType.invalidCredentials, message: 'Invalid email or password');
      // }

    } catch (e) {
      debugPrint(e.toString());
      _mapAndThrowError(e);
    }
  }

  Future<void> signOut() async {
    await Amplify.Auth.signOut();
  }

  // signup --> getOtp --> email --> submitOtp --> success --> app
  Future<void> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      await Amplify.Auth.signUp(
        username: email,
        password: password,
        options: SignUpOptions(
          userAttributes: {
            CognitoUserAttributeKey.email: email,
          },
        ),
      );
    } catch (e) {
      _mapAndThrowError(e);
    }
  }

  // resendOtp

  // submitOtp/verifyOtp
  Future<void> confirmSignUp({
    required String email,
    required String otp
  }) async {
    try {
      await Amplify.Auth.confirmSignUp(
        username: email,
        confirmationCode: otp,
      );
    } catch (e) {
      _mapAndThrowError(e);
    }
  }

  Future<void> submitResetOtp({
    required String otp
  }) async {
    try {
      // await Amplify.Auth.resetPassword(username: username)
    } catch (e) {
      _mapAndThrowError(e);
    }
  }

  // forgotPassword (email) --> cognito --> getOtp --> submitOtp --> success --> resetPassword --> login --> app
  Future<void> forgotPassword({
    required String email,
  }) async {
    try {
      await Amplify.Auth.resetPassword(username: email);
    } catch (e) {
      _mapAndThrowError(e);
    }
  }

  // resetPassword
  Future<bool> resetPassword({
    required String password
  }) async {
    await Future.delayed(Duration(seconds: 2));
    debugPrint(password);
    return true;
  }
}