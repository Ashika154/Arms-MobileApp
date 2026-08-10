import 'package:equatable/equatable.dart';
import '../../data/models/user_model.dart';

// Parent class for all auth states
abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

// App just opened - nothing happened yet
class AuthInitial extends AuthState {}

// Login is happening - show loading spinner
class AuthLoading extends AuthState {}

// Login success - carries user details
class AuthAuthenticated extends AuthState {
  final UserModel user;

  AuthAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

// User is not logged in - show login screen
class AuthUnauthenticated extends AuthState {}

// Login failed - carries error message
class AuthError extends AuthState {
  final String message;

  AuthError(this.message);

  @override
  List<Object?> get props => [message];
}