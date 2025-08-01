import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/core_component/failure_component.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/enums/week_days.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/exercises/domain/entities/exercises_entity.dart';
import 'package:gymify/modules/exercises/presentation/blocs/exercises_bloc.dart';
import 'package:gymify/modules/exercises/presentation/components/day_component.dart';
import 'package:gymify/modules/exercises/presentation/components/exercises_component.dart';

class WeekTab extends StatefulWidget {
  const WeekTab({super.key});

  @override
  State<WeekTab> createState() => _WeekTabState();
}

class _WeekTabState extends State<WeekTab> {
  String day = WeekDays.saturday.name;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DaysComponent(
          selectedDay: (p0) {
            setState(() {
              day = p0;
            });
          },
        ),
        BlocBuilder<ExercisesBloc, BaseState<List<ExercisesEntity>>>(
          bloc: sl<ExercisesBloc>()..add(GetExercisesByWeekEvent(day: day)),
          builder: (context, state) {
            if (state.isError) {
              return FailureComponent(failure: state.failure);
            } else if (state.isLoading) {
              return LoadingComponent();
            } else if (state.isSuccess) {
              return Expanded(
                child: ListView.builder(
                  itemCount: state.data!.length,
                  itemBuilder:
                      (context, index) => Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ExercisesComponent(exercise: state.data![index]),
                      ),
                ),
              );
            }
            return SizedBox();
          },
        ),
      ],
    );
  }
}
