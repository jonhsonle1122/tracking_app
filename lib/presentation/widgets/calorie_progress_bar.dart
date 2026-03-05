import 'package:flutter/material.dart';

class CalorieProgressBar extends StatelessWidget {
  final double target;
  final double consumed;

  const CalorieProgressBar({
    super.key,
    required this.target,
    required this.consumed,
  });

  @override
  Widget build(BuildContext context) {
    final double progress =
        target <= 0 ? 0.0 : (consumed / target).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        LinearProgressIndicator(
          value: progress,
          minHeight: 10,
          borderRadius: BorderRadius.circular(8),
        ),
        const SizedBox(height: 8),
        Text(
          '${consumed.toStringAsFixed(0)} / ${target.toStringAsFixed(0)} kcal',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

