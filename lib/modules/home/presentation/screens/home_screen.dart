import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/constants/app_gradient.dart';
import 'package:gymify/core/core_component/failure_component.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/core_component/pagination_list_view_component.dart';
import 'package:gymify/core/paths/svgs_paths.dart';
import 'package:gymify/core/services/cache_storage_services.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/utils/base_pagination_bloc/pagination_state.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/home/domain/entities/ads_entity.dart';
import 'package:gymify/modules/home/domain/entities/post_entity.dart';
import 'package:gymify/modules/home/presentation/blocs/ads_bloc/ads_bloc.dart';
import 'package:gymify/modules/home/presentation/blocs/posts_bloc/posts_bloc.dart';
import 'package:gymify/modules/home/presentation/components/ads_component.dart';
import 'package:gymify/modules/home/presentation/components/post_component.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String time() {
    final now = DateTime.now();
    final hour = now.hour;
    if (hour < 12) {
      return LocaleKeys.greetingMorning.tr();
    } else if (hour < 16) {
      return LocaleKeys.greetingAfternoon.tr();
    } else {
      return LocaleKeys.greetingEvening.tr();
    }
  }

  @override
  Widget build(BuildContext context) {
    print(CacheStorageServices().token);
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => sl<AdsBloc>()),
          BlocProvider(create: (context) => sl<PostsBloc>()),
        ],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Row(
              children: [
                Column(
                  children: [
                    Text(
                      time(),
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: AppColors.helloFontColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                    ),
                    ShaderMask(
                      shaderCallback:
                          (bounds) =>
                              AppGradient.textGradient.createShader(bounds),
                      child: Text(
                        "Suleiman" ?? CacheStorageServices().userName,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 20.sp,
                        ),
                      ),
                    ),
                  ],
                ),

                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset(SvgsPaths.categories),
                ),
              ],
            ),
            Builder(
              builder: (context) {
                return BlocBuilder<AdsBloc, BaseState<List<AdsEntity>>>(
                  bloc: context.read<AdsBloc>()..add(FetchAdsEvent()),
                  builder: (context, state) {
                    if (state.isError) {
                      return FailureComponent(failure: state.failure);
                    } else if (state.isLoading) {
                      return LoadingComponent();
                    } else if (state.isSuccess) {
                      return AdsComponent(ads: state.data!);
                    }
                    return SizedBox();
                  },
                );
              },
            ),
            Text(
              LocaleKeys.posts.tr(),
              style: Theme.of(context).textTheme.titleMedium,
            ),

            SizedBox(
              height: 500,
              child: Builder(
                builder: (context) {
                  return BlocBuilder<
                    PostsBloc,
                    PaginationState<List<PostEntity>>
                  >(
                    bloc:
                        context.read<PostsBloc>()
                          ..add(FetchPostFirstTimeEvent()),
                    builder: (context, state) {
                      if (state.isError) {
                        return FailureComponent(failure: state.failure);
                      } else if (state.isLoading) {
                        return LoadingComponent();
                      } else if (state.isSuccess) {
                        return PaginatedListView(
                          itemBuilder:
                              (p0) =>
                                  PostComponent(postEntity: state.data![p0]),
                          onCallMoreData:
                              () => context.read<PostsBloc>().add(
                                LoadMorePostEvent(),
                              ),
                          state: state,
                        );
                      }
                      return SizedBox();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
