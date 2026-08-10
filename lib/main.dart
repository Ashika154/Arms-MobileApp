import 'package:arms_inventory/presentation/blocs/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'presentation/blocs/auth_bloc.dart';
import 'presentation/blocs/auth_event.dart';
import 'presentation/blocs/product_bloc.dart';
import 'presentation/blocs/allotment_bloc.dart';
import 'presentation/screens/apccf_screen/apccf_dashboard.dart';
import 'presentation/screens/auth_screen/login_screen.dart';
import 'presentation/screens/circle_screen/circle_dashboard.dart';
import 'presentation/screens/division_screen/division_dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // MultiBlocProvider gives all BLoCs
    // to every screen in the app
    return MultiBlocProvider(
      providers: [

        // AuthBloc - for login and logout
        // CheckAuthStatus checks if already logged in
        BlocProvider<AuthBloc>(
          create: (_) => AuthBloc()
            ..add(CheckAuthStatus()),
        ),

        // ProductBloc - for arms/weapons
        BlocProvider<ProductBloc>(
          create: (_) => ProductBloc(),
        ),

        // AllotmentBloc - for allotments
        BlocProvider<AllotmentBloc>(
          create: (_) => AllotmentBloc(),
        ),

      ],
      child: MaterialApp(
        title: 'Arms Inventory',

        // remove debug banner on top right
        debugShowCheckedModeBanner: false,

        // apply our theme to whole app
        theme: AppTheme.lightTheme,

        // app starts from splash screen
        initialRoute: '/splash',

        // all screen routes defined here
        routes: {
          '/splash': (_) => const SplashScreen(),
          '/login': (_) => const LoginScreen(),
          '/apccf-dashboard': (_) => const ApccfDashboard(),
          '/circle-dashboard': (_) => const CircleDashboard(),
          '/division-dashboard': (_) => const DivisionDashboard(),
        },
      ),
    );
  }
}

// ─── SPLASH SCREEN ────────────────────────────────────────────
// This screen shows when app opens
// it checks if user is logged in or not
// then navigates to correct screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    // wait 2 seconds then check auth
    Future.delayed(const Duration(seconds: 2), _navigate);
  }

  void _navigate() {
    // read current auth state
    final state = context.read<AuthBloc>().state;

    if (state is AuthAuthenticated) {
      // user is logged in
      // go to correct dashboard based on role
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
    } else {
      // user is not logged in - go to login
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(

        // green gradient background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primaryDark,
              AppColors.primary,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // app icon
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.shield,
                  size: 60,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 24),

              // app name
              const Text(
                'Arms Inventory',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              // department name
              const Text(
                'Karnataka Forest Department',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),

              const SizedBox(height: 48),

              // loading spinner
              const CircularProgressIndicator(
                color: Colors.white54,
                strokeWidth: 2,
              ),

            ],
          ),
        ),
      ),
    );
  }
}
