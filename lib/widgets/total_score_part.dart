import 'package:flutter/material.dart';

class TotalScorePart extends StatelessWidget {
  final int myTotalScore;
  final int resultedScore;
  final VoidCallback resetQuizOnPressed;
  const TotalScorePart({
    super.key,
    required this.myTotalScore,
    required this.resultedScore,
    required this.resetQuizOnPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Text(
            'Congratulations!',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.copyWith(color: Colors.black),
          ),
          const SizedBox(height: 8.0),
          Text(
            'Your total score is : $myTotalScore ',
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(color: Colors.black),
          ),
          const SizedBox(height: 16.0),
          TextButton(
            onPressed: resetQuizOnPressed,
            child: Text(
              'Reset Quiz',
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(color: Colors.cyan[800]),
            ),
          ),
        ],
      ),
    );
  }
}
