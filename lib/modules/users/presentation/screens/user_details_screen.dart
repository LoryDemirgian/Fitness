import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/core_component/app_button.dart';
import 'package:gymify/core/core_component/custom_app_bar.dart';
import 'package:gymify/core/core_component/failure_component.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/core_component/show_snack_bar.dart';
import 'package:gymify/core/core_models/entities/message_response_entity.dart';
import 'package:gymify/core/paths/images_paths.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/utils/app_validator.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/auth/presentation/components/auth_text_form_field.dart';
import 'package:gymify/modules/users/domain/entities/comment_entity.dart';
import 'package:gymify/modules/users/domain/entities/users_entity.dart';
import 'package:gymify/modules/users/presentation/blocs/comment_bloc/comment_bloc.dart';
import 'package:gymify/modules/users/presentation/blocs/rate_bloc.dart/rate_bloc.dart';
import 'package:gymify/modules/users/presentation/components/custom_tap_bar.dart';
import 'package:gymify/modules/users/presentation/components/rating_level_bar.dart';
import 'package:gymify/modules/users/presentation/components/user_item_card.dart';

class UserDetailsScreen extends StatefulWidget {
  final UsersEntity user;
  const UserDetailsScreen({super.key, required this.user});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: LocaleKeys.specialtyDetails.tr()),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBioAndAddress(
              context,
              LocaleKeys.aboutUs.tr(),
              widget.user.bio,
            ),
            _buildBioAndAddress(
              context,
              LocaleKeys.address.tr(),
              widget.user.address,
            ),

            CustomTabBar(
              onTap: (p0) {
                setState(() {
                  index = p0;
                });
              },
            ),
            Expanded(child: tabs[index]),
          ],
        ),
      ),
    );
  }

  List<Widget> get tabs => [
    _buildEvaluation(context),
    _buildResultTab(),
    _buildCertificationTab(),
  ];

  Widget _buildEvaluation(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20.h),
        Row(
          children: [
            RatingLevelBar(),
            Spacer(),
            Column(
              children: [
                Text(
                  (widget.user.rate / 10).toString(),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),

                Row(
                  children: List.generate(
                    (widget.user.rate / 10).round(),
                    (index) => Icon(Icons.star, color: AppColors.yellow),
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 20.h),
        BlocBuilder<CommentBloc, BaseState<List<CommentEntity>>>(
          bloc:
              context.read<CommentBloc>()
                ..add(CommentEvent(id: widget.user.id)),
          builder: (context, state) {
            if (state.isError) {
              return FailureComponent(failure: state.failure);
            } else if (state.isLoading) {
              return LoadingComponent();
            } else if (state.isSuccess) {
              return SizedBox(
                height: 400.h,

                child: ListView.builder(
                  itemCount: state.data!.length,
                  itemBuilder:
                      (context, index) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Divider(),
                          Row(
                            children: List.generate(
                              state.data![index].score,
                              (index) => Icon(
                                Icons.star,
                                color: AppColors.yellow,
                                size: 20.sp,
                              ),
                            ),
                          ),
                          Text(
                            state.data![index].comment,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          Divider(),
                        ],
                      ),
                ),
              );
            }
            return SizedBox();
          },
        ),
        Center(
          child: AppButton(
            label: LocaleKeys.writeReview.tr(),
            onTap: () {
              showWriteReviewSheet(context);
            },
          ),
        ),
      ],
    );
  }

  Future<void> showWriteReviewSheet(BuildContext context) async {
    int score = 0;
    TextEditingController commentController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,

      builder: (context) {
        return BlocListener<RateBloc, BaseState<MessageResponseEntity>>(
          listener: (context, state) {
            if (state.isError) {
              context.pop();

              showSnackBar(context, state.errorMessage);
              context.read<CommentBloc>().add(CommentEvent(id: widget.user.id));
            } else if (state.isSuccess) {
              context.pop();
              showSnackBar(context, state.data!.message);
              context.read<CommentBloc>().add(CommentEvent(id: widget.user.id));
            }
          },
          child: StatefulBuilder(
            builder:
                (context, setState) => Form(
                  key: formKey,
                  child: SizedBox(
                    width: 500.w,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          SizedBox(height: 20.h),
                          Text(
                            LocaleKeys.rateTheServiceProvided.tr(),
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              5,
                              (index) => IconButton(
                                onPressed: () {
                                  setState(() {
                        
                                    score = index + 1;
                                  
                                  });
                                },
                                icon: Icon(
                                  Icons.star,
                                  color:
                                      index < score
                                          ? AppColors.yellow
                                          : AppColors.grey,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),

                          SizedBox(
                            height: 300.h,
                            child: AuthTextFormField(
                              maxLines: 8,
                              validator: AppValidator.nameValidator,
                              hint: LocaleKeys.writeReview.tr(),
                              controller: commentController,
                              keyboardType: TextInputType.multiline,
                            ),
                          ),

                          AppButton(
                            label: LocaleKeys.confirm.tr(),
                            onTap: () {
                              if (!formKey.currentState!.validate()) return;
                              context.read<RateBloc>().add(
                                RateEvent(
                                  id: widget.user.id,
                                  score: score,
                                  comment: commentController.text,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
          ),
        );
      },
    );
  }

  Widget _buildResultTab() {
    return ListView.builder(
      itemCount: widget.user.results.length,
      itemBuilder:
          (context, index) => UserItemCard(
            image: ImagesPaths.defaultEvent,
            description: widget.user.results[index].description,
          ),
    );
  }

  Widget _buildCertificationTab() {
    return ListView.builder(
      itemCount: widget.user.results.length,
      itemBuilder:
          (context, index) => UserItemCard(
            image: ImagesPaths.defaultEvent,
            description: widget.user.certificates[index].description,
          ),
    );
  }

  Widget _buildBioAndAddress(BuildContext context, String title, String data) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.aboutUsAndBioComponent[37]!,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(color: AppColors.primary),
          ),
          SizedBox(
            width: 200.w,
            child: Text(
              data,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: AppColors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
