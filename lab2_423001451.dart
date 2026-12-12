import 'dart:io';

class Student {
  String fullName;
  int studentId;
  List<double> grades;

  Student(this.fullName, this.studentId, this.grades);

  void displayProfile() {
    print('Student Name : $fullName');
    print('Student ID   : $studentId');
  }
}


double computeGrade(List<double> grades) {
  double sum = 0.0;

  for (int i = 0; i < grades.length; i++) {
    sum += grades[i];
  }

  return sum / grades.length;
}


void main() {
  print('=========================================');
  print('   UNIVERSITY STUDENT GRADE CALCULATOR   ');
  print('=========================================');

  print('Enter Student Full Name:');
  String fullName = stdin.readLineSync() ?? 'Unknown Student';

  print('Enter Student ID Number:');
  int studentId = int.parse(stdin.readLineSync() ?? '0');

  List<double> inputGrades = [];
  for (int i = 1; i <= 3; i++) {
    print('Enter Grade for Subject $i:');
    double grade = double.parse(stdin.readLineSync() ?? '0.0');
    inputGrades.add(grade);
  }

  Student student = Student(fullName, studentId, inputGrades);

  double average = computeGrade(student.grades);

  String status;
  if (average >= 75) {
    status = 'Passed';
  } else if (average >= 70) {
    status = 'Conditional';
  } else {
    status = 'Failed';
  }

  print('\n=========================================');
  print('           FINAL GRADE REPORT            ');
  print('=========================================');
  
  student.displayProfile();
  print('-----------------------------------------');
  print('Subject Grades:');

  for (int i = 0; i < student.grades.length; i++) {
    print('  Subject ${i + 1}: ${student.grades[i].toStringAsFixed(2)}');
  }

  print('-----------------------------------------');
  print('Final Average : ${average.toStringAsFixed(2)}');
  print('Status        : $status');
  print('=========================================');
}
