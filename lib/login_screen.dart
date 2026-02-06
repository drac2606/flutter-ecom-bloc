import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/auth/auth_bloc.dart';
import 'blocs/auth/auth_event.dart';
import 'blocs/auth/auth_state.dart';
import 'cubits/form_validation_cubit.dart';
import 'constants/app_colors.dart';
import 'constants/app_styles.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    // Add listeners for real-time validation
    emailController.addListener(() {
      context.read<FormValidationCubit>().validateEmail(emailController.text);
    });
    passwordController.addListener(() {
      context.read<FormValidationCubit>().validatePassword(passwordController.text);
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() {
    context.read<AuthBloc>().add(LoginRequested(
      email: emailController.text,
      password: passwordController.text,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              
              // Header con botón de regreso
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.white,
                      shape: const CircleBorder(),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Inicio de sesión',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 48), // Para balancear el layout
                ],
              ),
              
              const SizedBox(height: 32),
              
              // Título principal
              const Text(
                'Bienvenido a Purple Velvet ',
                style: AppStyles.headingMedium,
              ),
              
              const SizedBox(height: 8),
              
              // Subtítulo
              const Text(
                'Ingresa con tu usuario y contraseña o con una cuenta de Google.',
                style: AppStyles.bodyTextLight,
              ),
              
              const SizedBox(height: 32),
              
              // Campo de email
              BlocBuilder<FormValidationCubit, FormValidationState>(
                builder: (context, validationState) {
                  return TextField(
                    controller: emailController,
                    decoration: AppStyles.inputDecoration('Correo electrónico')
                        .copyWith(
                          hintText: 'usuairo@gmail.com',
                          hintStyle: const TextStyle(color: AppColors.textLight),
                        ),
                  );
                },
              ),
              
              const SizedBox(height: 16),
              
              // Campo de contraseña
              BlocBuilder<FormValidationCubit, FormValidationState>(
                builder: (context, validationState) {
                  return TextField(
                    controller: passwordController,
                    obscureText: _obscurePassword,
                    decoration: AppStyles.inputDecoration('Contraseña')
                        .copyWith(
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword ? Icons.visibility : Icons.visibility_off,
                              color: AppColors.textLight,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                  );
                },
              ),
              
              const SizedBox(height: 8),
              
              // Enlace de recuperar contraseña
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/recover'),
                  child: const Text(
                    'Recuperar Contraseña',
                    style: AppStyles.linkText,
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Botón de ingresar
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: authState is AuthLoading ? null : _login,
                      style: AppStyles.primaryButtonStyle,
                      child: authState is AuthLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                              ),
                            )
                          : const Text(
                              'Ingresar',
                              style: AppStyles.buttonText,
                            ),
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 16),
              
              // Botón de Google
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: AppStyles.secondaryButtonStyle,
                  icon: Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage('https://developers.google.com/identity/images/g-logo.png'),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  label: const Text(
                    'Ingresar con Google',
                    style: AppStyles.buttonTextSecondary,
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Enlace para crear cuenta
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      '¿Eres nuevo? ',
                      style: AppStyles.bodyTextLight,
                    ),
                    TextButton(
                      onPressed: () => Navigator.pushNamed(context, '/register'),
                      child: const Text(
                        'Crea una cuenta',
                        style: AppStyles.linkText,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}