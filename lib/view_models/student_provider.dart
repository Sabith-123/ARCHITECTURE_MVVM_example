import 'dart:convert';

import 'package:architecture_mvvm/models/student_model.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentProvider extends ChangeNotifier {
  List<StudentModel> studentList = [];

  void loadData() async {
    try {
      final pref = await SharedPreferences.getInstance();
      final studentString = pref.getString('student');
      if (studentString != null) {
        List decoded = jsonDecode(studentString);
        studentList = decoded
            .map((element) => StudentModel().getFromJson(element))
            .toList();

        notifyListeners();
      }
    } catch (e) {
      //handle error
      print('Error loading data: $e');
    }
  }

  void saveData() async {
    final pref = await SharedPreferences.getInstance();
    pref.setString(
      'student',
      jsonEncode(studentList.map((e) => e.toJson()).toList()),
    );
  }

  void addStudent(StudentModel student) {
    studentList.add(student);
    saveData();
    notifyListeners();
  }

  void removeStudent(int index) {
    studentList.removeAt(index);
    saveData();
    notifyListeners();
  }
}
