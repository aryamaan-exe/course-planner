import 'package:flutter/material.dart';
import 'newPlan.dart';
import 'util.dart';
import 'classes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Planner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 255, 95, 7), secondary: Color.fromARGB(255, 18, 42, 75), brightness: Brightness.dark),
        brightness: Brightness.dark,
      ),
      home: const HomePage(title: 'Your Plans'),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late List<Plan> plans;

  @override
  void initState() {
    super.initState();
    plans = [
      Plan(Semester.fall, 2025),
      Plan(Semester.spring, 2026),
      Plan(Semester.fall, 2026),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
                  backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                  title: Text(widget.title),
                ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Expanded(
                child: ListView.builder(
                  itemCount: plans.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      onTap: () => {},
                      title: Center(child: Text(plans[index].semesterLabel! + ' ' + plans[index].year!.toString())),
                    );
                }),
              )
            ],
          ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => newPage(context, const NewPlan()),
        tooltip: 'New Plan',
        child: const Icon(Icons.add),
      ), 
    );
  }
}
