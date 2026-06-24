import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as parser;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'classes.dart';

void newPage(BuildContext context, Widget page) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => page,
    ),
  );
}

void replacePage(BuildContext context, Widget page) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (_) => page,
    ),
    (route) => false,
  );
}

Future<String?> makeRequest(Course? course) async {
  Plan? plan = course?.plan;
  if (plan == null || course == null) return '';

  final response = await http.get(Uri.parse('https://courses.illinois.edu/schedule/${plan.year}/${plan.semester}/${course.dept}/${course.number}'));

  if (response.statusCode == 200) {
    final document = parser.parse(response.body);
    final element = document.querySelector('#app-course-info');

    if (element != null) {
      return element.text;
    }
  }
  
  return 'Request failed: ${response.statusCode}';
}

Future<Database> openDb() async {
  final dbPath = await getDatabasesPath();
  final path = join(dbPath, 'app.db');

  return openDatabase(
    path,
    version: 2,
    onCreate: (db, version) async {
      await db.execute('''
        CREATE TABLE courses(
          id INTEGER PRIMARY KEY,
          dept CHAR(4),
          number INTEGER,
          plan CHAR(6)
        )
      ''');

      await db.execute('''
        CREATE TABLE plans(
          id INTEGER PRIMARY KEY,
          semester CHAR(6),
          year INTEGER
        )
      ''');
    },
    onUpgrade: (db, oldVersion, newVersion) async {
      if (oldVersion < 2) {
        await db.execute('''
          ALTER TABLE courses
          MODIFY COLUMN id
          INTEGER PRIMARY KEY AUTOINCREMENT
        ''');

        await db.execute('''
          ALTER TABLE plans
          MODIFY COLUMN id
          INTEGER PRIMARY KEY AUTOINCREMENT
        ''');
      }
    },
  );
}