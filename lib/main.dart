import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'amplifyconfiguration.dart';

import 'package:digital_vault/features/auth/models/auth_model.dart';
import 'package:digital_vault/features/auth/providers/auth_provider.dart';
import 'package:digital_vault/features/auth/screens/auth_page.dart';
import 'package:digital_vault/features/home/screens/home_shell.dart';
import 'package:digital_vault/app/app_router.dart';

void main() async {
  await dotenv.load(fileName: '.env');
  await _configureAmplify();

  // SystemChrome.setEnabledSystemUIMode(
  //   SystemUiMode.edgeToEdge,
  // );

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({ super.key });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: switch (authState.authStatus) {
        AuthStatus.loading => const SplashPage(),

        AuthStatus.authenticated => const HomePage(),

        AuthStatus.unauthenticated => const AuthPage(),
      },
      onGenerateRoute: AppRouter.onGenerateRoute,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromRGBO(14, 26, 59, 1.0),
          foregroundColor: Color.fromRGBO(255, 255, 255, 1.0),

          // systemOverlayStyle: SystemUiOverlayStyle(
          //   statusBarColor: Colors.transparent,
          //
          //   // statusBarIconBrightness: Brightness.light,
          //   // statusBarBrightness: Brightness.dark,
          //
          //   systemNavigationBarColor: Color.fromRGBO(245, 245, 245, 1),
          //   systemNavigationBarIconBrightness: Brightness.dark,
          //   systemNavigationBarDividerColor: Color.fromRGBO(245, 245, 245, 0.5),
          // ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(color: Colors.white60),
          border: InputBorder.none,
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: Colors.white70,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromRGBO(18, 42, 108, 1.0),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          iconTheme: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const IconThemeData(color: Color.fromRGBO(18, 42, 108, 1),);
            }

            return const IconThemeData(color: Color.fromRGBO(18, 42, 108, 0.5),);
          }),

          indicatorColor: Color.fromRGBO(18, 42, 108, 0.05),
          indicatorShape: CircleBorder(),

          backgroundColor: Colors.white,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
          height: 60
        ),
      ),
    );
  }
}

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}


Future<void> _configureAmplify() async {
  try {
    final authPlugin = AmplifyAuthCognito();
    await Amplify.addPlugin(authPlugin);

    await Amplify.configure(amplifyconfig);
  } catch (e) {
    debugPrint('Amplify already configured');
  }
}