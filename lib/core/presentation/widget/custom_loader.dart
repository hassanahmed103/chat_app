import 'package:flutter/material.dart';

class CustomLoader extends StatelessWidget {
  const CustomLoader({super.key, this.color, this.dimension, this.value});

  final Color? color;
  final double? dimension;
  final double? value;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: dimension,
      child: CircularProgressIndicator(
        value: value,
        strokeWidth: 2,
        color: color ?? Theme.of(context).colorScheme.onPrimary,
        strokeCap: StrokeCap.round,
      ),
    );
  }
}