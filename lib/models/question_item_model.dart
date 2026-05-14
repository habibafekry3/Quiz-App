import 'package:flutter/material.dart';
import 'package:quiz_app/models/answer_item_model.dart';

class QuestionItemModel {
  final String title;
  final List<AnswerItemModel> avaliableAnswers;

  QuestionItemModel({required this.title, required this.avaliableAnswers});
}

List<QuestionItemModel> questions = [
  QuestionItemModel(
    title: "What is your favourit sport?",
    avaliableAnswers: [
      AnswerItemModel(
        title: 'Football',
        icon: Icons.sports_football,
        onPressed: () => debugPrint("Football"),
      ),
      AnswerItemModel(
        title: 'basketball',
        icon: Icons.sports_basketball,
        onPressed: () => debugPrint("basketball"),
      ),
      AnswerItemModel(
        title: 'volleyball',
        icon: Icons.sports_volleyball,
        onPressed: () => debugPrint("volleyball"),
      ),
      AnswerItemModel(
        title: 'Baseball',
        icon: Icons.sports_baseball,
        onPressed: () => debugPrint("Baseball"),
      ),
    ],
  ),
  QuestionItemModel(
    title: "What is your favourit color?",
    avaliableAnswers: [
      AnswerItemModel(
        title: 'Red',
        icon: Icons.color_lens_rounded,
        onPressed: () => debugPrint("Red"),
      ),
      AnswerItemModel(
        title: 'Black',
        icon: Icons.color_lens_rounded,
        onPressed: () => debugPrint("Black"),
      ),
      AnswerItemModel(
        title: 'Yellow',
        icon: Icons.color_lens_rounded,
        onPressed: () => debugPrint("Yellow"),
      ),
      AnswerItemModel(
        title: 'Green',
        icon: Icons.color_lens_rounded,
        onPressed: () => debugPrint("Green"),
      ),
    ],
  ),
  QuestionItemModel(
    title: "What is your favourit animal?",
    avaliableAnswers: [
      AnswerItemModel(title: 'Tiger', onPressed: () => debugPrint("Tiger")),
      AnswerItemModel(title: 'Cat', onPressed: () => debugPrint("Cat")),
      AnswerItemModel(title: 'Dog', onPressed: () => debugPrint("Dog")),
      AnswerItemModel(
        title: 'Elephant',
        onPressed: () => debugPrint("Elephant"),
      ),
    ],
  ),
  QuestionItemModel(
    title: "What is your favourit bird?",
    avaliableAnswers: [
      AnswerItemModel(title: 'Owl', onPressed: () => debugPrint("Owl")),
      AnswerItemModel(title: 'Pigeon', onPressed: () => debugPrint("Pigeon")),
      AnswerItemModel(title: 'Eagle', onPressed: () => debugPrint("Eagle")),
      AnswerItemModel(title: 'Robin', onPressed: () => debugPrint("Robin")),
    ],
  ),
];
