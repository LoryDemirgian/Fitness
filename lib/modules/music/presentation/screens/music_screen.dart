import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/core/core_component/failure_component.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/modules/music/domain/entities/music_entity.dart';
import 'package:gymify/modules/music/presentation/blocs/music_bloc.dart';
import 'package:gymify/modules/music/presentation/routes/details_route.dart';

class MusicScreen extends StatelessWidget {
  const MusicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MusicBloc>()..add(GetMusicEvent()),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocBuilder<MusicBloc, BaseState<List<MusicEntity>>>(
          builder: (context, state) {
            if (state.isError) {
              return FailureComponent(failure: state.failure);
            } else if (state.isLoading) {
              return LoadingComponent();
            } else if (state.isSuccess) {
              return GridView.builder(
                itemCount: state.data!.length,
                itemBuilder:
                    (context, index) => GestureDetector(
                      onTap:
                          () => context.pushNamed(
                            DetailsRoute.name,
                            extra: state.data![index],
                          ),
                      child: Column(
                        children: [
                          Image.network(state.data![index].image),
                          Text(
                            state.data![index].title,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
