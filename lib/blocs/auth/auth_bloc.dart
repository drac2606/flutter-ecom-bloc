import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<ResetPasswordRequested>(_onResetPasswordRequested);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    try {
      final isValid = authRepository.validateCredentials(
        event.email,
        event.password,
      );
      
      if (isValid) {
        emit(AuthSuccess(
          message: 'Credenciales correctas',
          email: event.email,
        ));
      } else {
        emit(const AuthFailure(message: 'Credenciales incorrectas'));
      }
    } catch (e) {
      emit(AuthFailure(message: e.toString()));
    }
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    try {
      if (event.password != event.confirmPassword) {
        emit(const AuthFailure(message: 'Las contraseñas no coinciden'));
        return;
      }
      
      if (event.password.length < 6) {
        emit(const AuthFailure(message: 'La contraseña debe tener al menos 6 caracteres'));
        return;
      }
      
      final success = authRepository.registerUser(
        name: event.name,
        email: event.email,
        password: event.password,
      );
      
      if (success) {
        emit(AuthSuccess(
          message: 'Usuario registrado exitosamente',
          email: event.email,
        ));
      } else {
        emit(const AuthFailure(message: 'El usuario ya existe'));
      }
    } catch (e) {
      emit(AuthFailure(message: e.toString()));
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    emit(AuthLogout());
  }

  Future<void> _onResetPasswordRequested(
    ResetPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    try {
      final success = authRepository.resetPassword(event.email);
      
      if (success) {
        emit(AuthSuccess(
          message: 'Se ha enviado un enlace de recuperación a tu correo',
          email: event.email,
        ));
      } else {
        emit(const AuthFailure(message: 'El correo no está registrado'));
      }
    } catch (e) {
      emit(AuthFailure(message: e.toString()));
    }
  }
} 