import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/auth/auth_bloc.dart';
import 'blocs/auth/auth_state.dart';
import 'cubits/form_validation_cubit.dart';
import 'repositories/auth_repository.dart';
import 'constants/app_colors.dart';
import 'portada_screen.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'recover_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) => AuthBloc(
            authRepository: AuthRepository(),
          ),
        ),
        BlocProvider<FormValidationCubit>(
          create: (context) => FormValidationCubit(),
        ),
      ],
      child: AuthListener(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Purple Velvet Auth',
          theme: ThemeData(
            primarySwatch: Colors.purple,
            scaffoldBackgroundColor: AppColors.background,
            primaryColor: AppColors.primary,
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
            useMaterial3: true, 
          ),
          initialRoute: '/',
          routes: {
            '/': (context) => const PortadaScreen(),
            '/login': (context) => const LoginScreen(),
            '/register': (context) => const RegisterScreen(),
            '/recover': (context) => const RecoverScreen(),
          },
        ),
      ),
    );
  }
}

// Auth State Listener Widget
class AuthListener extends StatelessWidget {
  final Widget child;

  const AuthListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: child,
    );
  }
}