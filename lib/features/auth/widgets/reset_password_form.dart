import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/auth_model.dart';
import '../providers/auth_provider.dart';
import 'package:digital_vault/core/validators/auth_validators.dart';

class ResetPasswordForm extends ConsumerStatefulWidget {
  const ResetPasswordForm({super.key});

  @override
  ConsumerState<ResetPasswordForm> createState() => _ResetPasswordFormState();
}

class _ResetPasswordFormState extends ConsumerState<ResetPasswordForm> {
  late final TextEditingController _passwordController;
  final _formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  void submit() async {
    if(_formKey.currentState!.validate()) {
      ref.read(authProvider.notifier).resetPassword(password: _passwordController.text);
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

          // reset password field

          TextFormField(
            controller: _passwordController,
            obscureText: !isPasswordVisible,
            decoration: InputDecoration(
              label: const Text('Reset Password'),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
                icon: Icon(
                  isPasswordVisible
                    ? Icons.visibility
                    : Icons.visibility_off,
                  size: 20,
                ),
              ),
            ),

            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) => AuthValidators.passwordValidator(value),
          ),

          const SizedBox(height: 16,),

          // reset button
          // new password is set and then state changes to login

          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: requestStatus == RequestStatus.loading? null : submit,
              child: requestStatus == RequestStatus.loading
                  ? const CircularProgressIndicator()
                  : const Text('Reset'),
            ),
          ),
        ],
      ),
    );
  }
}