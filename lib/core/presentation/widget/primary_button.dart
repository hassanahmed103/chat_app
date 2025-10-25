import 'package:chat_app/core/presentation/theme/palette_colors.dart';
import 'package:chat_app/core/presentation/widget/custom_loader.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.enabled = true,
    this.loading = false,
    this.loadingValue,
    this.leading,
    this.trailing,
    this.labelPadding = const EdgeInsets.symmetric(horizontal: 12),
    this.backgroundColor,
    this.textColor,
    this.expandTitle = false,
  });

  final VoidCallback onPressed;
  final String label;
  final bool enabled;
  final bool loading;
  final EdgeInsets labelPadding;
  final Widget? leading;
  final Widget? trailing;
  final double? loadingValue;
  final Color? backgroundColor;
  final Color? textColor;
  final bool expandTitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labelWidget = Padding(
      padding: labelPadding,
      child: Text(
        label,
        style: theme.textTheme.labelLarge?.copyWith(
          color: enabled
              ? textColor ??
              theme.filledButtonTheme.style?.foregroundColor?.resolve({})
              : theme.filledButtonTheme.style?.foregroundColor
              ?.resolve({WidgetState.disabled}),
        ),
      ),
    );
    return FilledButton(
      onPressed: (enabled && !loading) ? onPressed : null,
      style: FilledButton.styleFrom(
        backgroundBuilder:
        backgroundColor == null ? null : (_, __, child) => child!,
        backgroundColor: backgroundColor,
      ),
      child: loading
          ? CustomLoader(
        dimension: 24,
        value: loadingValue,
        color: enabled && !loading
            ? theme.colorScheme.onPrimary
            : Palette.neutral900,
      )
          : Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (leading != null) leading!,
          if (expandTitle)
            Expanded(child: Center(child: labelWidget))
          else
            labelWidget,
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}


/*
import 'package:chat_app/core/presentation/widget/custom_loader.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.enabled = true,
    this.height ,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool enabled;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: double.infinity,
      height: height?? 56,
      child: FilledButton(
        onPressed: enabled && !isLoading ? onPressed : null,
        style:theme.elevatedButtonTheme.style,
        child: isLoading
            ? SizedBox(
          height: 20,
          width: 20,
          child: CustomLoader(),
        )
            : Text(
          text,
          style: theme.textTheme.labelLarge?.copyWith(

          color: theme.colorScheme.onPrimary,
          ),
        ),
      ),
    );
  }
}
*/
