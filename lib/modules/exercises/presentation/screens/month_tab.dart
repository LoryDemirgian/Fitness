import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/core_component/app_button.dart';
import 'package:gymify/core/core_component/failure_component.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/exercises/domain/entities/exercises_entity.dart';
import 'package:gymify/modules/exercises/presentation/blocs/exercises_bloc.dart';
import 'package:gymify/modules/exercises/presentation/components/exercises_component.dart';

class MonthTab extends StatefulWidget {
  const MonthTab({super.key});

  @override
  State<MonthTab> createState() => _MonthTabState();
}

class _MonthTabState extends State<MonthTab> {
  DateTime? time;

  String getDay(DateTime? time) {
    if (time != null) {
      final format = DateFormat("yyyy-MM-dd");
      final day = format.format(time);
      return day;
    }
    return "";
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: AppButton(
            label: LocaleKeys.selectDay.tr(),
            onTap: () async {
              final time1 = await showDatePicker(
                context: context,
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(Duration(days: 30)),
              );

              setState(() {
                time = time1;
              });
            },
          ),
        ),

        time != null
            ? BlocBuilder<ExercisesBloc, BaseState<List<ExercisesEntity>>>(
              bloc:
                  sl<ExercisesBloc>()
                    ..add((GetExercisesByDateEvent(day: getDay(time)))),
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
                            child: ExercisesComponent(
                              exercise: state.data![index],
                            ),
                          ),
                    ),
                  );
                }
                return SizedBox();
              },
            )
            : SizedBox(),
      ],
    );
  }
}
