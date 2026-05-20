import 'package:digital_vault/features/auth/models/auth_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:digital_vault/features/auth/providers/auth_provider.dart';
import 'package:digital_vault/core/validators/auth_validators.dart';

class LoginForm extends ConsumerStatefulWidget{
  const LoginForm({ super.key });

  @override
  ConsumerState<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  final _formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void submit() async {
    if(_formKey.currentState!.validate()) {
      ref.read(authProvider.notifier).login(email: _emailController.text, password: _passwordController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authProvider, (prev, next) {
      final failure = next.failure;

      if(failure == null) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(failure.message),
        ),
      );
    });


    final requestStatus = ref.watch(authProvider).requestStatus;

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          // field for getting user email

          TextFormField(
            controller: _emailController,
            cursorColor: Colors.black,
            decoration: InputDecoration(
              label: const Text(
                'Email'
              ),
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

          TextFormField(
            controller: _passwordController,
            obscureText: !isPasswordVisible,
            cursorColor: Colors.black,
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

            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) => AuthValidators.passwordValidator(value),
          ),

          const SizedBox(height: 16,),

          // sign in button
          // if the user is verified it navigates to the app but if the credentials are wrong then an appropriate response is shown

          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              onPressed: requestStatus == RequestStatus.loading? null : submit,
              child: requestStatus == RequestStatus.loading
                ? const CircularProgressIndicator(color: Color.fromRGBO(18, 42, 108, 1.0),)
                : const Text('Sign in'),
            ),
          ),

          const SizedBox(height: 16,),

          // forgot password button

          TextButton(
            onPressed: () {
              ref.read(authProvider.notifier).goToForgotPassword();
            },
            child: const Text(
              'Forgot your password?',
              style: TextStyle(
                color: Color.fromRGBO(46, 85, 192, 1.0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}