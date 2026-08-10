import 'package:equatable/equatable.dart';

// Parent class for all auth events
// abstract means you cannot use AuthEvent directly
abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Fires when user clicks Login button
// carries username and password typed by user
class LoginRequested extends AuthEvent {
  final String username;
  final String password;

  LoginRequested({
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [username, password];
}

// Fires when user clicks Logout button
class LogoutRequested extends AuthEvent {}

// Fires when app opens
// checks if user is already logged in
class CheckAuthStatus extends AuthEvent {}