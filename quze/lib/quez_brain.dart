import 'package:flutter/material.dart';
import 'package:quze/question.dart';

class QuezBrain {
  int _questionsNumber = 0;
  List<Question> _questionsList = [
    Question(q: "how are your dear master hussian", a: false),
    Question(q: "I am find and you", a: true),
    Question(q: "whear are your gogin dear hussain ali ", a: true),
  ];
  String getQuestionText() {
    return _questionsList[_questionsNumber].QuestionText;
  }

  bool getCorrectAnswer() {
    return _questionsList[_questionsNumber].answer;
  }

  void nextQuestions() {
    if (_questionsNumber < _questionsList.length-1) {
      _questionsNumber++;
    }
  }
}
