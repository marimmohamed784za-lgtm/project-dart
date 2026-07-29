import "dart:io";

void main() {
  final String courseName = "Code Tech";
  var programName = "Student Management System";
  bool isRunning = true;

  List<Map<String, dynamic>> students = [
    {"name": "Mariam", "score": 88.0},
    {"name": "Alaa", "score": 80.0},
  ];

  while (isRunning) {
    print("===");
    print(courseName);
    print(programName);
    print("====");
    print("1. Add Student");
    print("2. Show All Students");
    print("3. search student");
    print("4. show statics");
    print("5. show subject");
    print("6. Exit");
    List data = ["Mariam", "Alaa"];
    if (data.contains("Alaa")) {
      print("done");
    } else {
      print("Not found!");
    }

    stdout.write("Enter choice(1-6): ");
    string? input = parse(stdin.readLineSync()!);
    if (input == null || int.tryParse(input) == null) {
      print("Invalid choice");
      contiune;
    }

    switch (choice) {
      case 1:
        stdout.write("Enter name: ");
        String uName = stdin.readLineSync()!;
        stdout.write("Enter score: ");
        double uScore = double.parse(stdin.readLineSync()!);

        var newStudent = {"name": uName, "score": uScore};
        students.add(newStudent);
        print("Student Added");
        break;

      case 2:
        for (var i = 0; i < students.length; i++) {
          print(students[i]["name"]);
          print(students[i]["score"]);
        }
        break;

      case 3:
        stdout.write("Enter name to search: ");
        String searchName = stdin.readLineSync()!;
        if (data.contains(searchName)) {
          print("done");
        } else {
          print("Not found!");
        }
        break;

      case 4:
        var total = 0.0;
        var cont = students.length;
        for (var i = 0; i < students.length; i++) {
          total = total + students[i]["score"];
        }
        var average = total / cont;
        print(average);
        break;

      case 5:
        print("Flutter");
        print("Dart");
        print("Database");
        break;

      case 6:
        print("Exit");
        isRunning = false;
        break;

      default:
        print("Invalid choice");
    }
  }
}
