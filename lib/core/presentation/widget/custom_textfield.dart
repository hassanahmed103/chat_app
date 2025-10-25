import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';

class CustomTextField extends HookWidget {
  const CustomTextField({
    super.key,
    this.controller,
    this.hint,
    this.label,
    this.keyboardType = TextInputType.text,
    this.enabled = true,
    this.validator,
    this.required = false,
    this.prefixIcon,
    this.suffixIcon,
    this.inputFormatters,
    this.maxLines = 1,
    this.onChanged,
    this.focusNode,
  });

  final TextEditingController? controller;
  final String? hint;
  final String? label;
  final TextInputType keyboardType;
  final bool enabled;
  final bool required;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;
  final void Function(String)? onChanged;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final obscureText = useState(keyboardType == TextInputType.visiblePassword);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const Gap( 20),
        ],
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: keyboardType,
          onChanged: onChanged,
          enabled: enabled,
          obscureText: obscureText.value,
          inputFormatters: inputFormatters,
          obscuringCharacter: '●',
          validator: validator,
          maxLines: maxLines,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontSize: 15,
            color: theme.colorScheme.onSurface,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: theme.inputDecorationTheme.hintStyle,
            filled: theme.inputDecorationTheme.filled,
            fillColor: theme.inputDecorationTheme.fillColor,
            contentPadding: theme.inputDecorationTheme.contentPadding,
            prefixIcon: prefixIcon != null
                ? Padding(
              padding: const EdgeInsets.only(left: 20, right: 12),
              child: prefixIcon,
            )
                : null,
            prefixIconConstraints: theme.inputDecorationTheme.prefixIconConstraints,
            suffixIcon: keyboardType == TextInputType.visiblePassword
                ? Padding(
              padding: const EdgeInsets.only(right: 20),
              child: IconButton(
                icon: Icon(
                  obscureText.value
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 20,
                ),
                color: isDark
                    ? theme.colorScheme.onSurface
                    : Colors.grey.shade400,
                onPressed: () => obscureText.value = !obscureText.value,
              ),
            )
                : suffixIcon != null
                ? Padding(
              padding: const EdgeInsets.only(right: 20),
              child: suffixIcon,
            )
                : null,
            suffixIconConstraints: theme.inputDecorationTheme.suffixIconConstraints,
            border: theme.inputDecorationTheme.border,
            enabledBorder: theme.inputDecorationTheme.enabledBorder,
            focusedBorder: theme.inputDecorationTheme.focusedBorder,
            errorBorder: theme.inputDecorationTheme.errorBorder,
            focusedErrorBorder: theme.inputDecorationTheme.focusedErrorBorder,
          ),
        ),
      ],
    );
  }
}