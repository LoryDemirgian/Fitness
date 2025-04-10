import 'package:gymify/core/core_component/app_button.dart';
import 'package:gymify/core/core_component/loading_component.dart';
import 'package:gymify/core/core_component/show_snack_bar.dart';
import 'package:gymify/core/enums/request_status.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/auth/domain/entities/user_entity.dart';
import 'package:gymify/modules/auth/presentation/routes/login_route.dart';
import 'package:gymify/modules/home/presentation/routes/home_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:go_router/go_router.dart';

import '../../../../core/services/service_locator.dart';
import '../../../../core/utils/app_validator.dart';
import '../blocs/register/register_bloc.dart';
import '../components/auth_text_form_fields.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    // provided a bloc
    return BlocProvider(
      create: (context) => sl<RegisterBloc>(),
      // listen to bloc state changes
      child: BlocListener<RegisterBloc, BaseState<UserEntity>>(
        listener: _registerListener,
        // build screen by bloc builder
        child: BlocBuilder<RegisterBloc, BaseState<UserEntity>>(
          builder: (context, state) {
            ///
            /// ... your screen
            return Scaffold(
              appBar: AppBar(),
              body: Form(
                key: formKey,
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  children: [
                    // Header
                    Text(
                      LocaleKeys.createAnAccount.tr(),
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                    Text(
                      LocaleKeys.enterYouDataToContinue.tr(),
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    // user name
                    SizedBox(height: 8.w),
                    Text(
                      LocaleKeys.userName.tr(),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    AuthTextFormField(
                      controller: nameController,
                      hint: LocaleKeys.enterYourName.tr(),
                      validator: AppValidator.nameValidator,
                      keyboardType: TextInputType.name,
                      prefixIcon: Icon(
                        Icons.person,
                        size: 18.sp,
                      ),
                    ),

                    // phone number
                    SizedBox(height: 4.w),
                    Text(
                      LocaleKeys.phoneNumber.tr(),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    AuthTextFormField(
                      controller: phoneNumberController,
                      hint: LocaleKeys.enterYourPhoneNumber.tr(),
                      validator: AppValidator.phoneValidator,
                      keyboardType: TextInputType.phone,
                      prefixIcon: Icon(
                        Icons.phone,
                        size: 18.sp,
                      ),
                    ),

                    // password
                    SizedBox(height: 4.w),
                    Text(
                      LocaleKeys.password.tr(),
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    AuthTextFormField(
                      controller: passwordController,
                      hint: LocaleKeys.enterPassword.tr(),
                      validator: AppValidator.passwordValidator,
                      keyboardType: TextInputType.visiblePassword,
                      isPass: true,
                      prefixIcon: Icon(
                        Icons.lock,
                        size: 18.sp,
                      ),
                    ),
                    SizedBox(height: 32.w),

                    // button
                    AppButton(
                      label: LocaleKeys.register.tr(),
                      onTap: () => _registerPressed(context, state),
                    ),

                    // fotter
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          LocaleKeys.haveAnAccount.tr(),
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        TextButton(
                          onPressed: () => context.go(LoginRoute.name),
                          child: Text(
                            LocaleKeys.login.tr(),
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        )
                      ],
                    ),

                    // loading
                    state.requestStatus == RequestStatus.loading
                        ? const LoadingComponent()
                        : const SizedBox.shrink(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _registerPressed(BuildContext context, BaseState<UserEntity> state) {
    if (!(formKey.currentState!.validate()) || state.isLoading) return;

    context.read<RegisterBloc>().add(
          RegisterButtonTappedEvent(
            name: nameController.text,
            password: passwordController.text,
            phoneNumber: phoneNumberController.text,
          ),
        );
  }

  void _registerListener(BuildContext context, BaseState<UserEntity> state) {
    if (state.isError) showSnackBar(context, state.errorMessage);

    if (state.isSuccess) {
      context.go(HomeRoute.name);
      showSnackBar(context, LocaleKeys.registerSuccessfully.tr());
    }
  }
}
