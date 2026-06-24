import 'util.dart';
import 'package:sqflite/sqflite.dart';

typedef Col = Map<String, Object?>;
typedef Result = List<Col>;

enum Semester {
  spring('Spring'),
  summer('Summer'),
  fall('Fall'),
  winter('Winter');

  const Semester(this.label);

  final String label;

  static Semester fromString(String value) {
    return Semester.values.firstWhere(
      (s) => s.label == value,
    );
  }
}

class Course {
  String? _title;
  String? _dept;
  int? _number;
  String? _description;
  Plan? _plan;

  Course(this._dept, this._number) {
    // if (_dept == null || _number == null) {
    //   return;
    // }
  }

  String? get description => _description;
  String? get dept => _dept;
  int? get number => _number;
  String get code => (_dept ?? '') + _number.toString();
  Plan? get plan => _plan;

  Future<void> loadDescription() async {
    _description = await makeRequest(this);
    print(_description);
  }
}

class Plan {
  Semester? _semester;
  String? _semesterLabel;
  int? _year;
  List<Course> _courses = [];

  Plan(this._semester, this._year) {
    if (_semester == null) {
      _semesterLabel = '';
    } else {
      _semesterLabel = _semester!.label;
    }
  }

  Semester? get semester => _semester;

  String? get semesterLabel => _semesterLabel;

  List<Course> get courses => _courses;

  int? get year => _year;

  Future<void> loadCourses(Database db) async {
    _courses = [];
    
    Result res = await db.rawQuery('''
      SELECT * FROM courses
      WHERE plan = ?
    ''', [toString()]);

    for (Col col in res) {
      Course course = Course(
        col['dept'] as String,
        col['number'] as int,
      );

      _courses.add(course);
    } 
  }

  @override
  String toString() {
    return (_semesterLabel?.substring(0, 2) ?? '') + (_year?.toString() ?? '');
  }
}

class User {
  List<Plan> _plans = [];
  Database? _db;

  User();

  List<Plan> get plans => _plans;
  Database? get db => _db;

  Future<void> loadPlans() async {
    Database db = await openDb();
    _db = db;
    Result res = await db.rawQuery('SELECT * FROM plans');
    for (Col col in res) {
      Plan plan = Plan(
        Semester.fromString(col['semester'] as String),
        col['year'] as int,
      );

      await plan.loadCourses(db);

      _plans.add(plan);
    }
  }

  void createPlan(Semester semester, int year) async {
    if (_db != null) {
      Database db = await openDb();
      _db = db;
    }

    Database db = _db!;
    await db.rawInsert('''
      INSERT INTO plans
      (semester, year)
      VALUES (?, ?)
    ''', [semester.label, year]);
  }

  Future<void> deletePlans() async {
    if (_db != null) {
      Database db = await openDb();
      _db = db;
    }

    Database db = _db!;
    await db.rawQuery('DELETE FROM plans');
    _plans = [];
  }

  Future<void> deleteCourses(Plan plan) async {
    if (_db != null) {
      Database db = await openDb();
      _db = db;
    }

    Database db = _db!;
    await db.rawQuery('''
      DELETE FROM courses
      WHERE plan = ?
    ''', [plan.toString()]);
    plan._courses = [];
  }

  Future<void> addCourse(Plan plan, String? dept, int? num) async {
    if (dept == null || num == null) return;

    if (_db != null) {
      Database db = await openDb();
      _db = db;
    }

    Database db = _db!;

    await db.rawInsert('''
      INSERT INTO courses
      (dept, number, plan)
      VALUES
      (?, ?, ?)
    ''', [dept, num, plan.toString()]);
  }
}