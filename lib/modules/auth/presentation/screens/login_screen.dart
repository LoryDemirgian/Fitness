import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/constants/app_gradient.dart';
import 'package:gymify/core/core_component/app_button.dart';

import 'package:gymify/core/core_component/custom_app_bar.dart';
import 'package:gymify/core/core_component/show_snack_bar.dart';

import 'package:gymify/core/paths/svgs_paths.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/utils/app_validator.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/auth/domain/entities/login_entity.dart';
import 'package:gymify/modules/auth/presentation/blocs/login_bloc/login_bloc.dart';
import 'package:gymify/modules/auth/presentation/components/auth_text_form_field.dart';
import 'package:gymify/modules/auth/presentation/routes/register_route.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginBloc>(),
      child: Scaffold(
        appBar: CustomAppBar(title: LocaleKeys.login.tr()),
        body: BlocConsumer<LoginBloc, BaseState<LoginEntity>>(
          listener: _loginListener,
          builder:
              (context, state) => Form(
                key: formKey,
                child: Center(
                  child: SizedBox(
                    width: 392.w,
                    child: ListView(
                      children: [
                        SvgPicture.asset(SvgsPaths.login),
                        Center(
                          child: ShaderMask(
                            shaderCallback:
                                (bounds) => AppGradient.textGradient
                                    .createShader(bounds),
                            child: Text(
                              LocaleKeys.welcomeBack.tr(),
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium!.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 32.sp,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 295.w,
                          child: Text(
                            LocaleKeys.useCredentialsToLogin.tr(),
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        SizedBox(height: 20.h),
                        SizedBox(
                          width: 392.w,
                          child: AuthTextFormField(
                            hint: LocaleKeys.email.tr(),
                            controller: emailController,
                            validator: AppValidator.emailValidator,
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.asset(SvgsPaths.userName),
                            ),
                          ),
                        ),
                        SizedBox(height: 20.h),
                        SizedBox(
                          height: 64.h,
                          width: 392.w,
                          child: AuthTextFormField(
                            maxLines: 1,
                            validator: AppValidator.passwordValidator,
                            controller: passwordController,
                            hint: LocaleKeys.password.tr(),

                            isPass: true,
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.asset(SvgsPaths.lock),
                            ),
                          ),
                        ),

                        Align(
                          alignment: Alignment.topRight,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              "${LocaleKeys.forgetPassword.tr()}?",
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium!.copyWith(
                                color: AppColors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 50.h),

                        AppButton(
                          isLoading: state.isLoading,
                          label: LocaleKeys.login.tr(),
                          onTap: () => _loginPressed(context),
                        ),
                        TextButton(
                          onPressed: () => context.go(RegisterRoute.name),

                          child: Text(
                            "${LocaleKeys.doNotHaveAnAccount.tr()}${LocaleKeys.register.tr()}",
                            style: Theme.of(context).textTheme.bodyLarge!
                                .copyWith(fontWeight: FontWeight.w500),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
        ),
      ),
    );
  }

  void _loginListener(BuildContext context, BaseState<LoginEntity> state) {
    if (state.isError) {
      showSnackBar(context, state.errorMessage);
    }
    if (state.isSuccess) {
      showSnackBar(context, state.data!.message);
    }
  }

  _loginPressed(BuildContext context) {
    if (!AppValidator().checkValidateFormsKeys(forms: [formKey])) return;
    context.read<LoginBloc>().add(
      LoginEvent(
        email: emailController.text,
        password: passwordController.text,
      ),
    );
  }
}
