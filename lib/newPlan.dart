import 'package:flutter/material.dart';
import 'util.dart';
import 'main.dart';
import 'classes.dart';

const Map<Semester, String> semesterLabels = {
  Semester.spring: 'Spring',
  Semester.summer: 'Summer',
  Semester.fall: 'Fall',
  Semester.winter: 'Winter',
};

class NewPlan extends StatefulWidget {
  final User user;

  const NewPlan({
    super.key,
    required this.user,
  });

  @override
  State<NewPlan> createState() => _NewPlanState();
}

class _NewPlanState extends State<NewPlan> {
  Semester selectedSemester = Semester.spring;
  DateTime selectedYear = DateTime.now();

  @override
  Widget build(BuildContext context) {
    User user = widget.user;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('New Plan'),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownMenu<Semester>(
              initialSelection: selectedSemester,
              dropdownMenuEntries: semesterLabels.entries
                  .map(
                    (entry) => DropdownMenuEntry<Semester>(
                      value: entry.key,
                      label: entry.value,
                    ),
                  )
                  .toList(),
              onSelected: (Semester? value) {
                if (value == null) return;

                setState(() {
                  selectedSemester = value;
                });
              },
            ),
            SizedBox(
              width: 300,
              height: 300,
              child: YearPicker(
                firstDate: DateTime.now(),
                lastDate: DateTime(DateTime.now().year + 4),
                selectedDate: selectedYear,
                onChanged: (DateTime value) {
                  setState(() {
                    selectedYear = value;
                  });
                },
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.inversePrimary,
                ),
              onPressed: () {
                user.createPlan(selectedSemester, selectedYear.year);
                replacePage(context, HomePage(title: 'Your Plans'));
              },
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Next'),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}