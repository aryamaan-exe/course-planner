import 'package:flutter/material.dart';
import 'package:planner/util.dart';
import 'newCourse.dart';
import 'classes.dart';

class PlanPage extends StatefulWidget {
  final Plan plan;
  final User user;

  const PlanPage({
    super.key,
    required this.plan,
    required this.user,
  });

  @override
  State<PlanPage> createState() => _PlanPageState();
}

class _PlanPageState extends State<PlanPage> {
  late Future<void> courseFuture;

  @override
  void initState() {
    super.initState();
    courseFuture = widget.plan.loadCourses(widget.user.db!);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
        appBar: AppBar(
                  backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                  title: Text('${widget.plan.semesterLabel!} ${widget.plan.year.toString()}'),
                ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              FutureBuilder(future: courseFuture, builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                return Expanded(
                  child: ListView.builder(
                    itemCount: widget.plan.courses.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        onTap: () => {
                          newPage(context, PlanPage(plan: widget.user.plans[index], user: widget.user,))
                        },
                        title: Center(child: Text(widget.plan.courses[index].code)),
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
              onPressed: () => {
                newPage(context, NewCourse(plan: widget.plan, user: widget.user))
              },
              tooltip: 'New Course',
              child: const Icon(Icons.add),
            ), 
            SizedBox(width: size.width * 0.12),
            FloatingActionButton(
              heroTag: 'delete',
              onPressed: () async {
                await widget.user.deleteCourses(widget.plan);
                setState(() {
                  courseFuture = widget.plan.loadCourses(widget.user.db!);
                });
              },
              tooltip: 'Delete Courses',
              child: const Icon(Icons.delete),
            ),
          ],
        )
    );
  }
}