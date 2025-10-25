import 'package:chat_app/core/app/router/routes.dart';
import 'package:chat_app/core/presentation/screens/bad_router.dart';
import 'package:chat_app/features/auth/presentation/providers/auth_controller.dart';
import 'package:chat_app/features/splash/screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final goRouterProvider=NotifierProvider<GoRouterController,GoRouter>(GoRouterController.new);


// علشان يتنقل بين الصفحات
final navigatorKeyProvider = Provider<GlobalKey<NavigatorState>>((ref) {
  return GlobalKey<NavigatorState>();
});
class GoRouterController extends Notifier<GoRouter>{

  void initListeners() {
    ref.listen(authControllerProvider, (previous , next) {
      if (next.isLoading || next.isRefreshing) return;
      //if ( next.valueOrNull== previous?.valueOrNull) return;
      state.refresh();
    });
  }


  @override
  GoRouter build() {
    initListeners();
    return GoRouter(
    navigatorKey: ref.read(navigatorKeyProvider),
      initialLocation: SplashScreen.route,
      errorBuilder: (_,_)=>BadRouteScreen(),
      routes: ref.read(routesProvider),
    );
  }


  }
