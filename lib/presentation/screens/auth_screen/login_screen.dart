import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/auth_bloc.dart';
import '../../blocs/auth_event.dart';
import '../../blocs/auth_state.dart';
import '../../../core/theme/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  // formKey helps us validate the form
  final _formKey = GlobalKey<FormState>();

  // controllers read what user typed
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  // controls show/hide password
  bool _obscurePassword = true;

  // always dispose controllers
  // to free memory when screen closes
  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // called when user clicks Login button
  void _onLoginPressed() {
    // check if all fields are filled correctly
    if (_formKey.currentState!.validate()) {
      // send LoginRequested event to AuthBloc
      context.read<AuthBloc>().add(
        LoginRequested(
          username: _usernameController.text.trim(),
          password: _passwordController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(

        // listener handles navigation and messages
        // it runs when state changes
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            // navigate based on role
            final role = state.user.role;
            if (role == 'APCCF') {
              Navigator.pushReplacementNamed(
                  context, '/apccf-dashboard');
            } else if (role == 'Circle') {
              Navigator.pushReplacementNamed(
                  context, '/circle-dashboard');
            } else {
              Navigator.pushReplacementNamed(
                  context, '/division-dashboard');
            }
          }

          if (state is AuthError) {
            // show error message at bottom
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },

        // builder builds the UI
        builder: (context, state) {
          return Container(

            // green gradient background
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primaryDark,
                  AppColors.primary,
                  AppColors.primaryLight,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),

            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const SizedBox(height: 40),

                    // ─── App Icon ──────────────────────────
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.shield,
                        size: 52,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ─── App Name ──────────────────────────
                    const Text(
                      'Arms Inventory',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const Text(
                      'Karnataka Forest Department',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white70,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // ─── Login Card ────────────────────────
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [

                            // card title
                            const Text(
                              'Sign In',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const Text(
                              'Enter your credentials',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                              ),
                            ),

                            const SizedBox(height: 24),

                            // ─── Username Field ────────────
                            TextFormField(
                              controller: _usernameController,
                              decoration: const InputDecoration(
                                labelText: 'Username',
                                prefixIcon: Icon(
                                    Icons.person_outline),
                              ),
                              // validate - cannot be empty
                              validator: (value) {
                                if (value == null ||
                                    value.isEmpty) {
                                  return 'Please enter username';
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 16),

                            // ─── Password Field ────────────
                            TextFormField(
                              controller: _passwordController,
                              // hides password text
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                prefixIcon: const Icon(
                                    Icons.lock_outline),
                                // eye icon to show/hide password
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword =
                                      !_obscurePassword;
                                    });
                                  },
                                ),
                              ),
                              validator: (value) {
                                if (value == null ||
                                    value.isEmpty) {
                                  return 'Please enter password';
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 24),

                            // ─── Login Button ──────────────
                            // show spinner when loading
                            // show button when not loading
                            state is AuthLoading
                                ? const Center(
                              child:
                              CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            )
                                : ElevatedButton(
                              onPressed: _onLoginPressed,
                              child: const Text('Sign In'),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // version text at bottom
                    const Text(
                      'v1.0.0 • Karnataka Forest Department',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}