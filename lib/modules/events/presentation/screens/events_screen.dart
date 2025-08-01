import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/core_component/custom_app_bar.dart';
import 'package:gymify/core/core_component/failure_component.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/core_component/show_snack_bar.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/events/presentation/blocs/events_bloc.dart';
import 'package:gymify/modules/events/presentation/blocs/events_state.dart';
import 'package:gymify/modules/events/presentation/components/event_component.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<EventsBloc>()..add(GetEventsEvent()),

      child: Scaffold(
        appBar: CustomAppBar(title: LocaleKeys.event.tr()),
        body: BlocConsumer<EventsBloc, EventsState>(
          listener: _bookEventListener,
          builder: (context, state) {
            if (state is GetEventsStateLoading) {
              return LoadingComponent();
            } else if (state is GetEventsStateError) {
              return FailureComponent(failure: state.failure);
            } else if (state is GetEventsStateSuccess) {
              return ListView.builder(
                itemCount: state.data.length,
                itemBuilder:
                    (context, index) => EventComponent(
                      event: state.data[index],

                      onTap:
                          () => context.read<EventsBloc>().add(
                            BookEvent(state.data[index].id),
                          ),
                    ),
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }

  void _bookEventListener(BuildContext context, EventsState state) {
    if (state is BookEventStateError) {
      showSnackBar(context, state.failure.message);
      context.read<EventsBloc>().add(GetEventsEvent());
    } else if (state is BookEventStateSuccess) {
      showSnackBar(context, state.data.message);
      context.read<EventsBloc>().add(GetEventsEvent());
    }
  }
}
