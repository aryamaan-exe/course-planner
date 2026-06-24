import 'package:flutter/material.dart';
import 'newPlan.dart';
import 'util.dart';
import 'classes.dart';
import 'databaseInitializer.dart';
import 'planPage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initDatabaseFactory();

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
  late User user;
  late Future<void> plansFuture;

  @override
  void initState() {
    super.initState();
    user = User();
    plansFuture = user.loadPlans();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
        appBar: AppBar(
                  backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                  title: Text(widget.title),
                ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              FutureBuilder(future: plansFuture, builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                return Expanded(
                  child: ListView.builder(
                    itemCount: user.plans.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        onTap: () => {
                          newPage(context, PlanPage(plan: user.plans[index], user: user,))
                        },
                        title: Center(child: Text(user.plans[index].semesterLabel! + ' ' + user.plans[index].year!.toString())),
                      );
                  }),
                );
              }) 
            ],
          ),
      ),
      floatingActionButton: Row(
        children: [
          SizedBox(width: size.width * 0.1),
          FloatingActionButton(
            heroTag: 'add',
            onPressed: () => newPage(context, NewPlan(user: user)),
            tooltip: 'New Plan',
            child: const Icon(Icons.add),
          ), 
          SizedBox(width: size.width * 0.12),
          FloatingActionButton(
            heroTag: 'delete',
            onPressed: () async {
              await user.deletePlans();
              setState(() {
                plansFuture = user.loadPlans();
              });
            },
            tooltip: 'Delete Plans',
            child: const Icon(Icons.delete),
          ),
        ],
      )
    );
  }
}
