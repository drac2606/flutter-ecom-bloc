import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/auth/auth_bloc.dart';
import 'blocs/auth/auth_event.dart';
import 'blocs/auth/auth_state.dart';
import 'cubits/form_validation_cubit.dart';
import 'constants/app_colors.dart';
import 'constants/app_styles.dart';

class RecoverScreen extends StatefulWidget {
  const RecoverScreen({super.key});

  @override
  State<RecoverScreen> createState() => _RecoverScreenState();
}

class _RecoverScreenState extends State<RecoverScreen> {
  final TextEditingController emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Add listener for real-time validation
    emailController.addListener(() {
      context.read<FormValidationCubit>().validateEmail(emailController.text);
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void _resetPassword() {
    context.read<AuthBloc>().add(ResetPasswordRequested(
      email: emailController.text,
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
                    'Recuperar Contraseña',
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
                'Recuperar contraseña',
                style: AppStyles.headingMedium,
              ),
              
              const SizedBox(height: 8),
              
              // Instrucciones
              const Text(
                'Introduce tu correo electrónico para restablecer tu contraseña',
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
              
              const SizedBox(height: 24),
              
              // Botón de enviar enlace
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  return SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: authState is AuthLoading ? null : _resetPassword,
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
                              'Enviar enlace de recuperación',
                              style: AppStyles.buttonText,
                            ),
                    ),
                  );
                },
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