import 'package:flutter/material.dart';
import 'package:flutter_exam_1/feedbackScreen.dart';

class FeedbackApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FeedbackScreen(),
    );
  }

}