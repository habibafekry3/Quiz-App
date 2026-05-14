import 'package:flutter/material.dart';
import 'package:quiz_app/models/question_item_model.dart';
import 'package:quiz_app/widgets/answer_item.dart';
import 'package:quiz_app/widgets/present_indicator_item.dart';
import 'package:quiz_app/widgets/question_item.dart';
import 'package:quiz_app/widgets/total_score_part.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int questionIndex = 0, myTotalScore = 0;
  int answerChosen = -1;
  int resultedScore = questions.length * 10;
  bool showTotalScore = false;
  @override
  Widget build(BuildContext context) {
    showTotalScore = myTotalScore >= resultedScore;
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: !showTotalScore
            ? Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    QuestionItem(questionItem: questions[questionIndex]),
                    const SizedBox(height: 30),

                    PresentIndicatorItem(
                      questionIndex: questionIndex,
                      questionsLength: questions.length,
                    ),
                    const SizedBox(height: 30),

                    Column(
                      children: [
                        ...List.generate(
                          questions[questionIndex].avaliableAnswers.length,
                          (index) => AnswerItem(
                            answerMap: questions[questionIndex]
                                .avaliableAnswers[index],
                            isAnswerChosen: answerChosen == index,
                            quetionIndexChangeCallback: () {
                              setState(() {
                                answerChosen = index;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    SizedBox(
                      height: 60,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // to check if the answer chosen or not
                          if (answerChosen > -1) {
                            if (questionIndex + 1 < questions.length) {
                              setState(() {
                                questionIndex += 3;
                              });
                            }

                            setState(() {
                              myTotalScore += 10;
                              answerChosen = -1;
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: (questionIndex + 1 < questions.length)
                            ? const Text('Next')
                            : const Text('Finish'),
                      ),
                    ),
                  ],
                ),
              )
            : TotalScorePart(
                myTotalScore: myTotalScore,
                resultedScore: resultedScore,
                resetQuizOnPressed: () {
                  setState(() {
                    questionIndex = 0;
                    myTotalScore = 0;
                  });
                },
              ),
      ),
    );
  }
}
