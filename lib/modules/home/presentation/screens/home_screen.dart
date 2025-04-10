import 'package:gymify/core/core_component/failure_component.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/modules/home/presentation/components/app_drawer.dart';
import 'package:gymify/modules/home/presentation/components/category_component.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/base_state.dart';
import '../../domain/entities/category_entity.dart';
import '../blocs/home_bloc/home_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    // provided a bloc
    return BlocProvider(
      create: (context) => sl<HomeBloc>()
        ..add(const FetchCategoryEvent("6500093bfb0cb3db4a28be3a")),
      // listen to bloc state changes
      child: BlocListener<HomeBloc, BaseState<List<CategoryEntity>>>(
        listener: _homeListener,
        // build screen by bloc builder
        child: Scaffold(
          drawer: const AppDrawer(),
          appBar: AppBar(
            title: Text(
              "Base Project V2",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          body: BlocBuilder<HomeBloc, BaseState<List<CategoryEntity>>>(
            builder: (context, state) {
              if (state.isSuccess) {
                return ListView.separated(
                  padding: EdgeInsets.all(3.w),
                  separatorBuilder: (context, index) => SizedBox(height: 4.w),
                  itemCount: state.data!.length,
                  itemBuilder: (context, index) =>
                      CategoryComponent(category: state.data![index]),
                );
              }
              if (state.isError) {
                return FailureComponent(failure: state.failure);
              }

              return const LoadingComponent();
            },
          ),
        ),
      ),
    );
  }

  void _homeListener(
      BuildContext context, BaseState<List<CategoryEntity>> state) {
    // TODO: implement listen cases
  }
}
