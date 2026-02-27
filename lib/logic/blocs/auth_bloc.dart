import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// ─── Events ───────────────────────────────────────────────
abstract class AuthEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class OtpSubmitted extends AuthEvent {
  final String otp;
  OtpSubmitted(this.otp);
  @override
  List<Object> get props => [otp];
}

class NameSaved extends AuthEvent {
  final String name;
  NameSaved(this.name);
  @override
  List<Object> get props => [name];
}

class AuthReset extends AuthEvent {}

// ─── States ───────────────────────────────────────────────
abstract class AuthState extends Equatable {
  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class OtpVerified extends AuthState {}

class ProfileSaved extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
  @override
  List<Object> get props => [message];
}

// ─── BLoC ─────────────────────────────────────────────────
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<OtpSubmitted>(_onOtpSubmitted);
    on<NameSaved>(_onNameSaved);
    on<AuthReset>((_, emit) => emit(AuthInitial()));
  }

  Future<void> _onOtpSubmitted(
    OtpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 2));
    // TODO: integrate real OTP verification API
    if (event.otp.length == 6) {
      emit(OtpVerified());
    } else {
      emit(AuthError('Please enter a valid 6-digit OTP'));
    }
  }

  Future<void> _onNameSaved(NameSaved event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));
    // TODO: save name to backend/local storage
    if (event.name.trim().isNotEmpty) {
      emit(ProfileSaved());
    } else {
      emit(AuthError('Please enter your name'));
    }
  }
}
