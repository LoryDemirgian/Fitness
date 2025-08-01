import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/core/core_component/custom_app_bar.dart';
import 'package:gymify/core/core_component/failure_component.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/enums/user_enum.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/users/domain/entities/users_entity.dart';
import 'package:gymify/modules/users/presentation/blocs/users_bloc.dart';
import 'package:gymify/core/core_component/filter_component.dart';
import 'package:gymify/modules/users/presentation/components/users_item_component.dart';
import 'package:gymify/modules/users/presentation/routes/user_details_route.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  int currentIndex = 0;

  List<String> titles = [];
  @override
  void initState() {
    titles = UserEnum.values.map((e) => e.name).toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: LocaleKeys.specialty.tr()),
      body: BlocProvider(
        create: (context) => sl<UsersBloc>(),
        child: Column(
          children: [
            FilterComponent(
              title: titles,
              index: (p0) {
                setState(() {
                  currentIndex = p0;
                });
              },
            ),

            SizedBox(height: 20.h),

            Builder(
              builder:
                  (context) =>
                      _buildUsers(context, UserEnum.values[currentIndex].role),
            ),
          ],
        ),
      ),
    );
  }

  _buildUsers(BuildContext context, String role) {
    return BlocBuilder<UsersBloc, BaseState<List<UsersEntity>>>(
      bloc: context.read<UsersBloc>()..add(GetUsersEvent(role)),
      builder: (context, state) {
        if (state.isLoading) {
          return LoadingComponent();
        } else if (state.isError) {
          return FailureComponent(failure: state.failure);
        } else if (state.isSuccess) {
          return Expanded(
            child: ListView.builder(
              itemCount: state.data!.length,
              itemBuilder:
                  (context, index) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: InkWell(
                      onTap:
                          () => context.pushNamed(
                            UserDetailsRoute.name,
                            extra: state.data![index],
                          ),
                      child: UsersItemComponent(user: state.data![index]),
                    ),
                  ),
            ),
          );
        }
        return SizedBox();
      },
    );
  }
}
