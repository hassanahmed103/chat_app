/*
import 'package:chat_app/core/data/local/key_storge.dart';
import 'package:chat_app/features/splash/provider/splash_state.dart';
import 'package:chat_app/core/data/local/locale_storge.dart';

final splashControllerProvider = NotifierProvider<SplashController, SplashState>(
  SplashController.new,
);

class SplashController extends Notifier<SplashState> {
  late final SplashRepository _splashRepository;
  late final GoRouter _router;

  @override
  SplashState build() {
    _splashRepository = ref.read(splashRepositoryProvider);
    _router = ref.read(goRouterProvider);

    checkConnectivity();

    return const SplashState();
  }

  Future<void> checkConnectivity() async {
    final connectivity = await Connectivity().checkConnectivity();

    final isDisconnected = connectivity.contains(ConnectivityResult.none);

    if (isDisconnected) {
      state = state.copyWith(isConnected: false);
      return;
    }

    await checkCredentials();
  }

  Future<void> checkCredentials() async {
    final credentials = await ref.read(storageProvider.notifier).getCredentials();

    if (credentials == null) return _router.go(WelcomeScreen.route);

    verifyToken(credentials: credentials);
  }

  Future<void> verifyToken({required Credentials credentials}) async {
    final result = await _splashRepository.verifyToken(token: credentials.accessToken);

    result.fold(
      (failure) async => await refreshToken(credentials: credentials, failure: failure),
      (_) => _router.go(DashboardScreen.route),
    );
  }

  Future<void> refreshToken({required Credentials credentials, required Failure failure}) async {
    final result = await _splashRepository.refreshToken(token: credentials.refreshToken);

    result.fold(
      (_) {
        failure.toast();
        ref.read(authControllerProvider.notifier).updateCredentials(null);
        _router.go(WelcomeScreen.route);
      },
      (accessCredentials) {
        final creds = credentials.copyWith(
          accessToken: accessCredentials.accessToken,
          refreshToken: accessCredentials.refreshToken,
        );
        ref.read(authControllerProvider.notifier).updateCredentials(creds);
        _router.go(DashboardScreen.route);
      },
    );
  }
}
*/
