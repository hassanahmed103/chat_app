import 'package:chat_app/features/auth/presentation/screen/signin_screen.dart';
import 'package:chat_app/features/auth/presentation/screen/signup_screen.dart';
import 'package:chat_app/features/splash/screen/splash_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routesProvider = Provider.autoDispose<List<RouteBase>>((ref) {
  return [
    GoRoute(path: SplashScreen.route, builder: (context, state) => SplashScreen()),
    GoRoute(path: SignInScreen.route, builder: (context, state) => SignInScreen()),
    GoRoute(path: SignUpScreen.route, builder: (context, state) => SignUpScreen()),
  ];
});
