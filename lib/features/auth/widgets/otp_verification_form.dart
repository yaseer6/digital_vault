import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_vault/features/auth/providers/auth_provider.dart';
import 'package:digital_vault/core/validators/auth_validators.dart';
import '../models/auth_model.dart';

import 'dart:async';

class OtpVerificationForm extends ConsumerStatefulWidget {
  final AuthFlow flow;

  const OtpVerificationForm({
    super.key,
    required this.flow,
  });

  @override
  ConsumerState<OtpVerificationForm> createState() => _OtpVerificationFormState();
}

class _OtpVerificationFormState extends ConsumerState<OtpVerificationForm> {
  late final TextEditingController _otpController;
  final _formKey = GlobalKey<FormState>();

  late Timer _timer;
  int _secondsLeft = 60;
  bool canResend = false;
  
  @override
  void initState() {
    super.initState();
    _otpController = TextEditingController();
    startTimer();
  }
  
  @override
  void dispose() {
    _otpController.dispose();
    _timer.cancel();
    super.dispose();
  }

  void submit() async {
    if(!_formKey.currentState!.validate()) {
      return;
    }

    if(widget.flow == AuthFlow.signup) {

      ref.read(authProvider.notifier).submitSignupOtp(otp: _otpController.text);
      _timer.cancel();

    } else if (widget.flow == AuthFlow.resetPassword) {

      ref.read(authProvider.notifier).submitResetOtp(otp: _otpController.text);

      _timer.cancel();
    }
  }

  void startTimer() {
    _secondsLeft = 60;
    canResend = false;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if(_secondsLeft == 0) {
          _timer.cancel();

          setState(() {
            canResend = true;
          });
        } else {
          setState(() {
            _secondsLeft--;
          });
        }
      },
    );
  }

  void resendOtp() {


    startTimer();
  }

  @override
  Widget build(BuildContext context) {
    final requestStatus = ref.watch(authProvider).requestStatus;

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          // otp field
          // takes only digits as input for otp and validates as well

          TextFormField(
            controller: _otpController,
            cursorColor: Colors.black,
            decoration: InputDecoration(
              label: const Text('Enter OTP'),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            // autofillHints: [AutofillHints.oneTimeCode],

            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            maxLength: 6,

            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) => AuthValidators.otpValidator(value),
          ),

          const SizedBox(height: 16,),

          // otp verification button

          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: requestStatus == RequestStatus.loading? null : submit,
              child: requestStatus == RequestStatus.loading
                  ? const CircularProgressIndicator()
                  : const Text('Continue'),
            ),
          ),

          const SizedBox(height: 32,),

          // resend code timer display
          // add a dynamic timer

          if(_secondsLeft != 0)
            Text(
              'You can resend code in $_secondsLeft seconds',
              style: const TextStyle(
                color: Color.fromRGBO(108, 108, 108, 1),
              ),
            ),

          // resend otp button

          TextButton(
            onPressed: canResend? resendOtp : null,
            child: Text(
              'Resend code',
              style: TextStyle(
                fontSize: 16,
                color: canResend? Color.fromRGBO(46, 85, 192, 1.0) : Color.fromRGBO(128, 128, 128, 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
