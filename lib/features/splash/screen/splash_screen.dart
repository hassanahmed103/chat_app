import 'package:chat_app/core/app/constant/assets.dart';
import 'package:chat_app/core/app/localization/locale_keys.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  static const route = '/splash';
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(Assets.logo),
            Gap(100),
            Text(LocaleKeys.chatApp.tr(), style: theme.textTheme.displaySmall),
          ],
        ),
      ),
    );
  }
}
