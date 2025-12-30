import 'package:flutter/cupertino.dart';

class HomeViewModel extends ChangeNotifier{
  //=================== subject ============
  List<String> subject = ['Physics', 'Biology', 'Chemistry', 'Math'];
  List<String> title = [
    'Practice tests for Physics',
    'Practice tests for Biology',
    'Practice tests for Chemistry',
    'Practice tests for Math',
  ];
  List<String> paper = [
    'UPSC Previous Paper',
    'NEET Previous Paper',
    'JEE Previous Paper',
  ];
  List<String> subtitle = [
    'Practice with past questions.',
    'Practice with past questions.',
    'Practice with past questions.',
  ];
  //====================selected button ================
  int selectedButton = 0;
  void selectSubject(int index) {
    selectedButton = index;
    notifyListeners();
  }
}