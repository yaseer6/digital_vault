import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_vault/features/auth/providers/auth_provider.dart';
import 'package:digital_vault/core/validators/auth_validators.dart';
import '../models/auth_model.dart';

class ForgotPasswordForm extends ConsumerStatefulWidget {
  const ForgotPasswordForm({super.key});

  @override
  ConsumerState<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends ConsumerState<ForgotPasswordForm> {
  late final TextEditingController _emailController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void submit() async {
    if(_formKey.currentState!.validate()) {
      ref.read(authProvider.notifier).forgotPassword(email: _emailController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final requestStatus = ref.watch(authProvider).requestStatus;

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          // email field

          TextFormField(
            controller: _emailController,
            cursorColor: Colors.black,
            decoration: InputDecoration(
              label: const Text('Email'),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            keyboardType: TextInputType.emailAddress,

            autovalidateMode: AutovalidateMode.onUnfocus,
            validator: (value) => AuthValidators.emailValidator(value),
          ),

          const SizedBox(height: 16,),

          // continue button
          // asks cognito for otp if email exists in user pool else an appropriate response is given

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
        ],
      ),
    );
  }
}