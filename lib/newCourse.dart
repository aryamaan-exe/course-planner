import 'package:planner/main.dart';
import 'package:planner/planPage.dart';
import 'package:planner/util.dart';

import 'classes.dart';
import 'package:flutter/material.dart';

class NewCourse extends StatefulWidget {
  final Plan plan;
  final User user;

  const NewCourse({
    super.key,
    required this.plan,
    required this.user,
  });

  @override
  State<NewCourse> createState() => NewCourseState();
}

class NewCourseState extends State<NewCourse> {
  final _dept = TextEditingController();
  final _num = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Add a Course'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: size.width * 0.5,
              child: TextField(
                controller: _dept,
                decoration: InputDecoration(
                  labelText: 'Department'
                ),
              )
            ),
            SizedBox(
              width: size.width * 0.5,
              child: TextField(
                controller: _num,
                decoration: InputDecoration(
                  labelText: 'Course Number'
                ),
              )
            ),
            SizedBox(height: size.height * 0.05),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.inversePrimary,
                ),
              onPressed: () async {
                await widget.user.addCourse(widget.plan, _dept.text, int.tryParse(_num.text));
                replacePage(context, HomePage(title: 'Your Plans'));
                newPage(context, PlanPage(plan: widget.plan, user: widget.user));
              },
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Add Course'),
                  SizedBox(width: 8),
                  Icon(Icons.add),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}