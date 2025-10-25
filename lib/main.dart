import 'package:chat_app/core/app/localization/localization.dart';
import 'package:chat_app/firebase_options.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/app/constant/assets.dart';
import 'core/app/localization/locale_keys.dart';
import 'core/app/router/go_router.dart';
import 'core/data/local/locale_storge.dart';
import 'core/presentation/provider/theme_provider.dart';
import 'core/presentation/theme/custom_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  final sharedPrefs = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      overrides: [
        localeStorageProvider.overrideWith(() => StorgeController(sharedPrefs)),
      ],
      child: EasyLocalization(
        path: Assets.translations,
        supportedLocales: Localization.supportedLocales.map((locale) => locale.locale).toList(),
        fallbackLocale: AppLocale.en.locale,
        child: const MyApp(),
      ),
    ),
  );
}

final class MyApp extends ConsumerWidget with CustomTheme {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      themeMode: ref.watch(themeProvider),
      theme: lightTheme(context),
      darkTheme: darkTheme(context),

      title: 'chat app',
      debugShowCheckedModeBanner: false,
      routerConfig: ref.watch(goRouterProvider),


    );
  }
}

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(LocaleKeys.hello.tr()),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    ref.read(themeProvider.notifier).changeTheme(ref.read(themeProvider));
                  },
                  icon: const Icon(Icons.dark_mode),
                ),
                IconButton(
                  icon: const Icon(Icons.language),
                  onPressed: () async {
                    final newLocale = context.locale.languageCode == 'en'
                        ? const Locale('ar')
                        : const Locale('en');
                    await context.setLocale(newLocale);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}