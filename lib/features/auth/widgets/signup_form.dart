import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_vault/features/auth/providers/auth_provider.dart';
import 'package:digital_vault/core/validators/auth_validators.dart';
import 'package:digital_vault/features/auth/models/auth_model.dart';

class SignupForm extends ConsumerStatefulWidget {
  const SignupForm({super.key});

  @override
  ConsumerState<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends ConsumerState<SignupForm> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;

  final _formKey = GlobalKey<FormState>();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // implementation of signup button

  void submit() async {
    if(_formKey.currentState!.validate()) {
      ref.read(authProvider.notifier).signup(name: _nameController.text, email: _emailController.text, password: _passwordController.text);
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

          // user name field

          TextFormField(
            controller: _nameController,
            cursorColor: Colors.black,
            decoration: InputDecoration(
              label: const Text('Name'),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            textInputAction: TextInputAction.next,

            validator: (value) => AuthValidators.nameValidator(value),
          ),

          const SizedBox(height: 16,),

          // email field
          // validates email

          TextFormField(
            controller: _emailController,
            cursorColor: Colors.black,
            decoration: InputDecoration(
              label: const Text('Email',),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),

            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,

            validator: (value) => AuthValidators.emailValidator(value),
          ),

          const SizedBox(height: 16,),

          // password field
          // takes password with minimum length of 6
          // password is obscured and visibility token is also present

          TextFormField(
            controller: _passwordController,
            cursorColor: Colors.black,
            obscureText: !isPasswordVisible,
            decoration: InputDecoration(
              label: const Text('Password'),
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

            textInputAction: TextInputAction.next,

            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) => AuthValidators.passwordValidator(value),
          ),

          const SizedBox(height: 16,),

          // confirm password field
          // same UI as password field, used for matching passwords

          TextFormField(
            controller: _confirmPasswordController,
            cursorColor: Colors.black,
            obscureText: !isConfirmPasswordVisible,
            decoration: InputDecoration(
              label: const Text('Confirm Password'),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    isConfirmPasswordVisible = !isConfirmPasswordVisible;
                  });
                },
                icon: Icon(
                  isConfirmPasswordVisible
                      ? Icons.visibility
                      : Icons.visibility_off,
                  size: 20,
                ),
              ),
            ),

            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) => AuthValidators.confirmPasswordValidator(value, _passwordController.text),
          ),

          const SizedBox(height: 16,),

          // signup button
          // sends request to cognito to create user an and requests for 6 digit otp to be verified in otp form

          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: requestStatus == RequestStatus.loading? null : submit,
              child: requestStatus == RequestStatus.loading
                  ? const CircularProgressIndicator()
                  : const Text('Sign up'),
            ),
          ),
        ],
      ),
    );
  }
}
