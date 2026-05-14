import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class PresentIndicatorItem extends StatelessWidget {
  final int questionIndex;
  final int questionsLength;

  const PresentIndicatorItem({
    super.key,
    required this.questionIndex,
    required this.questionsLength,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text.rich(
          TextSpan(
            text: 'Step ${questionIndex + 1}',
            style: Theme.of(context).textTheme.titleSmall,
            children: [
              TextSpan(
                text: ' of $questionsLength',
                style: Theme.of(
                  context,
                ).textTheme.titleSmall!.copyWith(color: Colors.grey),
              ),
            ],
          ),
        ),
        const SizedBox(height: 5),

        LinearPercentIndicator(
          width: 350,
          padding: EdgeInsets.all(0),
          barRadius: Radius.circular(12.0),
          lineHeight: 5.0,
          animation: true,
          animationDuration: 500,
          percent: (questionIndex + 1) / questionsLength,
          progressColor: Colors.cyan[600],
          backgroundColor: Colors.cyan[50],
        ),
      ],
    );
  }
}
