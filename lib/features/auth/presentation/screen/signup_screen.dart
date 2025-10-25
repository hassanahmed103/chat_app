import 'package:chat_app/core/app/constant/assets.dart';
import 'package:chat_app/core/app/localization/locale_keys.dart';
import 'package:chat_app/core/presentation/widget/custom_textfield.dart';
import 'package:chat_app/core/presentation/widget/primary_button.dart';
import 'package:chat_app/features/auth/presentation/screen/signin_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});
  static const route = '/signUp';
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => context.pop, icon: Icon(Icons.arrow_back_ios_new)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: SingleChildScrollView(
          child: Column(
            spacing: 12,
            children: [
              Text(LocaleKeys.createYourAccount, style: theme.textTheme.displayMedium),
              Gap(50),
              CustomTextField(
                hint: LocaleKeys.name.tr(),
                required: true,
                prefixIcon: SvgPicture.asset(Assets.user),
              ),
              CustomTextField(
                hint: LocaleKeys.email.tr(),
                required: true,
                prefixIcon: SvgPicture.asset(Assets.email),
              ),
              CustomTextField(
                hint: LocaleKeys.password.tr(),
                keyboardType: TextInputType.visiblePassword,
                required: true,
                prefixIcon: SvgPicture.asset(Assets.password),
              ),
              Gap(12),
              PrimaryButton(
                label:  LocaleKeys.register.tr(),
                onPressed: () => context.push(SignInScreen.route),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
