import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

class FormValidationState extends Equatable {
  final bool isEmailValid;
  final bool isPasswordValid;
  final bool isNameValid;
  final bool isConfirmPasswordValid;
  final String? emailError;
  final String? passwordError;
  final String? nameError;
  final String? confirmPasswordError;

  const FormValidationState({
    this.isEmailValid = true,
    this.isPasswordValid = true,
    this.isNameValid = true,
    this.isConfirmPasswordValid = true,
    this.emailError,
    this.passwordError,
    this.nameError,
    this.confirmPasswordError,
  });

  bool get isFormValid => 
      isEmailValid && isPasswordValid && isNameValid && isConfirmPasswordValid;

  FormValidationState copyWith({
    bool? isEmailValid,
    bool? isPasswordValid,
    bool? isNameValid,
    bool? isConfirmPasswordValid,
    String? emailError,
    String? passwordError,
    String? nameError,
    String? confirmPasswordError,
  }) {
    return FormValidationState(
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      isNameValid: isNameValid ?? this.isNameValid,
      isConfirmPasswordValid: isConfirmPasswordValid ?? this.isConfirmPasswordValid,
      emailError: emailError,
      passwordError: passwordError,
      nameError: nameError,
      confirmPasswordError: confirmPasswordError,
    );
  }

  @override
  List<Object?> get props => [
        isEmailValid,
        isPasswordValid,
        isNameValid,
        isConfirmPasswordValid,
        emailError,
        passwordError,
        nameError,
        confirmPasswordError,
      ];
}

class FormValidationCubit extends Cubit<FormValidationState> {
  FormValidationCubit() : super(const FormValidationState());

  void validateEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    final isValid = emailRegex.hasMatch(email);
    
    emit(state.copyWith(
      isEmailValid: isValid,
      emailError: isValid ? null : 'Ingrese un correo válido',
    ));
  }

  void validatePassword(String password) {
    final isValid = password.length >= 6;
    
    emit(state.copyWith(
      isPasswordValid: isValid,
      passwordError: isValid ? null : 'La contraseña debe tener al menos 6 caracteres',
    ));
  }

  void validateName(String name) {
    final isValid = name.trim().length >= 2;
    
    emit(state.copyWith(
      isNameValid: isValid,
      nameError: isValid ? null : 'El nombre debe tener al menos 2 caracteres',
    ));
  }

  void validateConfirmPassword(String password, String confirmPassword) {
    final isValid = password == confirmPassword && confirmPassword.isNotEmpty;
    
    emit(state.copyWith(
      isConfirmPasswordValid: isValid,
      confirmPasswordError: isValid ? null : 'Las contraseñas no coinciden',
    ));
  }

  void resetValidation() {
    emit(const FormValidationState());
  }
} 