import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/auth/auth_bloc.dart';
import 'blocs/auth/auth_event.dart';
import 'blocs/auth/auth_state.dart';
import 'cubits/form_validation_cubit.dart';
import 'constants/app_colors.dart';
import 'constants/app_styles.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    // Add listeners for real-time validation
    nameController.addListener(() {
      context.read<FormValidationCubit>().validateName(nameController.text);
    });
    emailController.addListener(() {
      context.read<FormValidationCubit>().validateEmail(emailController.text);
    });
    passwordController.addListener(() {
      context.read<FormValidationCubit>().validatePassword(passwordController.text);
      // Also validate confirm password when password changes
      context.read<FormValidationCubit>().validateConfirmPassword(
        passwordController.text,
        confirmController.text,
      );
    });
    confirmController.addListener(() {
      context.read<FormValidationCubit>().validateConfirmPassword(
        passwordController.text,
        confirmController.text,
      );
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void _register() {
    context.read<AuthBloc>().add(RegisterRequested(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
      confirmPassword: confirmController.text,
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
                    'Registro',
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
              
              // Campo de nombre
              BlocBuilder<FormValidationCubit, FormValidationState>(
                builder: (context, validationState) {
                  return TextField(
                    controller: nameController,
                    decoration: AppStyles.inputDecoration('Nombre')
                        .copyWith(
                          hintText: 'nombre apellido',
                          hintStyle: const TextStyle(color: AppColors.textLight),
                        ),
                  );
                },
              ),
              
              const SizedBox(height: 16),
              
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
              
              const SizedBox(height: 16),
              
              // Campo de confirmar contraseña
              BlocBuilder<FormValidationCubit, FormValidationState>(
                builder: (context, validationState) {
                  return TextField(
                    controller: confirmController,
                    obscureText: _obscureConfirmPassword,
                    decoration: AppStyles.inputDecoration('Confirmar Contraseña')
                        .copyWith(
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirmPassword ? Icons.visibility : Icons.visibility_off,
                              color: AppColors.textLight,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureConfirmPassword = !_obscureConfirmPassword;
                              });
                            },
                          ),
                        ),
                  );
                },
              ),
              
              const SizedBox(height: 24),
              
              // Botón de registrar
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: authState is AuthLoading ? null : _register,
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
                              'Registrar',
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
                    'Registrar con Google',
                    style: AppStyles.buttonTextSecondary,
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Enlace para iniciar sesión
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      '¿Ya tienes cuenta? ',
                      style: AppStyles.bodyTextLight,
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'Inicia Sesión',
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