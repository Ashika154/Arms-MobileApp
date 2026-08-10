import 'package:bloc/bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/user_model.dart';
import '../../data/services/mock_data_service.dart';
import '../../core/constants/app_constants.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {

  // MockDataService to call login function
  final MockDataService _mock = MockDataService();

  // super(AuthInitial()) means - start with AuthInitial state
  AuthBloc() : super(AuthInitial()) {

    // Tell BLoC which function handles which event
    on<LoginRequested>(_onLogin);
    on<LogoutRequested>(_onLogout);
    on<CheckAuthStatus>(_onCheckAuth);
  }

  // ─── LOGIN ────────────────────────────────────────────────
  Future<void> _onLogin(
      LoginRequested event,
      Emitter<AuthState> emit,
      ) async {

    // Step 1 - show spinner
    emit(AuthLoading());

    try {
      // Step 2 - call mock login with username and password
      final userData = await _mock.login(
        event.username,
        event.password,
      );

      // Step 3 - create UserModel from response
      final user = UserModel(
        id: userData['id']!,
        name: userData['name']!,
        username: userData['username']!,
        role: userData['role']!,
        token: 'mock_token_${userData['id']}',
      );

      // Step 4 - save to phone storage
      // so user stays logged in after closing app
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(AppConstants.tokenKey, user.token!);
      await prefs.setString(AppConstants.userRoleKey, user.role);
      await prefs.setString(AppConstants.userNameKey, user.name);
      await prefs.setString(AppConstants.userIdKey, user.id);

      // Step 5 - emit success with user object
      emit(AuthAuthenticated(user));

    } catch (e) {
      // If login fails - show error message
      emit(AuthError(
        e.toString().replaceAll('Exception: ', ''),
      ));
    }
  }

  // ─── LOGOUT ───────────────────────────────────────────────
  Future<void> _onLogout(
      LogoutRequested event,
      Emitter<AuthState> emit,
      ) async {

    // Clear all saved data from phone storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    // Tell screen user is logged out
    emit(AuthUnauthenticated());
  }

  // ─── CHECK AUTH ───────────────────────────────────────────
  Future<void> _onCheckAuth(
      CheckAuthStatus event,
      Emitter<AuthState> emit,
      ) async {

    // Read saved token from phone storage
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(AppConstants.tokenKey);

    if (token != null && token.isNotEmpty) {

      // Token found - user is already logged in
      // rebuild user object from saved data
      final user = UserModel(
        id: prefs.getString(AppConstants.userIdKey) ?? '',
        name: prefs.getString(AppConstants.userNameKey) ?? '',
        username: '',
        role: prefs.getString(AppConstants.userRoleKey) ?? '',
        token: token,
      );
      emit(AuthAuthenticated(user));

    } else {
      // No token - user needs to login
      emit(AuthUnauthenticated());
    }
  }
}