import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:quze/quez_brain.dart';

QuezBrain quzeBarain = QuezBrain();
void main() {
  runApp(Quze());
}

class Quze extends StatelessWidget {
  const Quze({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(title: const Text("Quze App")),
        body: const SafeArea(child: QuzePage()),
      ),
    );
  }
}

class QuzePage extends StatefulWidget {
  const QuzePage({super.key});
  @override
  State<QuzePage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<QuzePage> {
  List<Icon> scoreKeeper = [];
  void checkAnser(bool userAnser) {
    bool correctAnswer = quzeBarain.getCorrectAnswer();
    setState(() {
      if (correctAnswer == userAnser) {
        scoreKeeper.add(Icon(Icons.check, color: Colors.green));
      } else {
        scoreKeeper.add(Icon(Icons.close, color: Colors.red));
      }
      quzeBarain.nextQuestions();
    });
  }

  int questionsnumber = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Text(
                quzeBarain.getQuestionText(),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 28),
              ),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: SizedBox(
            height: 65,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                checkAnser(true);
              },
              child: const Text(
                "TRUE",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: SizedBox(
            height: 65,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                checkAnser(false);
              },
              child: const Text(
                "FALSE",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        Row(children: scoreKeeper),
        const SizedBox(height: 10),
      ],
    );
  }
}
