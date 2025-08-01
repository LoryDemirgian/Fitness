import 'package:flutter/material.dart';
import 'package:gymify/core/core_component/filter_component.dart';
import 'package:gymify/core/enums/date_filter.dart';
import 'package:gymify/modules/exercises/presentation/screens/day_tab.dart';
import 'package:gymify/modules/exercises/presentation/screens/meal_plan_tab.dart';
import 'package:gymify/modules/exercises/presentation/screens/month_tab.dart';
import 'package:gymify/modules/exercises/presentation/screens/week_tab.dart';

class ExercisesScreen extends StatefulWidget {
  const ExercisesScreen({super.key});

  @override
  State<ExercisesScreen> createState() => _ExercisesScreenState();
}

class _ExercisesScreenState extends State<ExercisesScreen> {
  List<String> titles = [];
  int currentIndex = 0;
  @override
  void initState() {
    titles = ExercisesFilter.values.map((e) => e.displayName).toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: Column(
        children: [
          FilterComponent(
            title: titles,
            index: (p0) {
              setState(() {
                currentIndex = p0;
              });
            },
          ),
          Expanded(child: tabs.elementAt(currentIndex)),
        ],
      ),
    );
  }

  List<Widget> tabs = [DayTab(), WeekTab(), MonthTab(), MealPlanTab()];
}
