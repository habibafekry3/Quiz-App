import 'package:flutter/material.dart';
import 'package:quiz_app/models/answer_item_model.dart';

class AnswerItem extends StatelessWidget {
  final AnswerItemModel answerMap;
  final VoidCallback quetionIndexChangeCallback;
  final bool isAnswerChosen;

  const AnswerItem({
    super.key,
    required this.answerMap,
    required this.quetionIndexChangeCallback,
    required this.isAnswerChosen,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SizedBox(
        height: 60,
        width: double.infinity,
        child: InkWell(
          onTap: () {
            answerMap.onPressed();
            quetionIndexChangeCallback();
          },
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black12),
              borderRadius: BorderRadius.circular(12.0),
              color: isAnswerChosen ? Colors.cyan[800] : Colors.white,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(
                    answerMap.icon,
                    size: 30,
                    color: isAnswerChosen ? Colors.white : Colors.black,
                  ),
                  const SizedBox(width: 16.0),
                  Text(
                    answerMap.title,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: isAnswerChosen ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
