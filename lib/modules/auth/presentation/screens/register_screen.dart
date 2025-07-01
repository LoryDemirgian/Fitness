import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/core/constants/app_gradient.dart';
import 'package:gymify/core/core_component/app_button.dart';
import 'package:gymify/core/core_component/custom_app_bar.dart';
import 'package:gymify/core/core_component/show_snack_bar.dart';
import 'package:gymify/core/paths/svgs_paths.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/utils/app_validator.dart';
import 'package:gymify/core/utils/base_state.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/auth/domain/entities/register_entity.dart';
import 'package:gymify/modules/auth/presentation/blocs/register_bloc.dart/register_bloc.dart';
import 'package:gymify/modules/auth/presentation/components/auth_text_form_field.dart';
import 'package:gymify/modules/auth/presentation/routes/login_route.dart';
import 'package:gymify/modules/auth/presentation/routes/verify_code_route.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<RegisterBloc>(),
      child: Scaffold(
        appBar: CustomAppBar(title: LocaleKeys.register.tr()),
        body: BlocConsumer<RegisterBloc, BaseState<RegisterEntity>>(
          listener: _registerListener,
          builder:
              (context, state) => Form(
                key: _formKey,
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
                        Center(
                          child: SizedBox(
                            width: 295.w,
                            child: Text(
                              LocaleKeys.useCredentialsToRegister.tr(),
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                        ),
                        AuthTextFormField(
                          hint: LocaleKeys.name.tr(),
                          controller: nameController,
                          validator: AppValidator.nameValidator,
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset(SvgsPaths.userName),
                          ),
                        ),
                        SizedBox(height: 20.h),
                        AuthTextFormField(
                          hint: LocaleKeys.email.tr(),
                          controller: emailController,
                          validator: AppValidator.emailValidator,
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset(SvgsPaths.userName),
                          ),
                        ),
                        SizedBox(height: 20.h),
                        AuthTextFormField(
                          hint: LocaleKeys.phoneNumber.tr(),
                          controller: phoneController,

                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset(SvgsPaths.userName),
                          ),
                        ),

                        SizedBox(height: 20.h),
                        AuthTextFormField(
                          validator: AppValidator.passwordValidator,
                          controller: passwordController,
                          hint: LocaleKeys.password.tr(),
                          maxLines: 1,
                          isPass: true,
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset(SvgsPaths.lock),
                          ),
                        ),
                        SizedBox(height: 20.h),
                        AuthTextFormField(
                          validator:
                              (value) => AppValidator.conformPasswordValidator(
                                passwordController.text,
                                value,
                              ),
                          controller: confirmPasswordController,
                          hint: LocaleKeys.confirmPassword.tr(),
                          maxLines: 1,
                          isPass: true,
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SvgPicture.asset(SvgsPaths.lock),
                          ),
                        ),

                        SizedBox(height: 20.h),

                        AppButton(
                          isLoading: state.isLoading,
                          label: LocaleKeys.createAccount.tr(),
                          onTap: () => _registerPresses(context),
                        ),
                        TextButton(
                          onPressed: () => context.go(LoginRoute.name),
                          child: Text(
                            "${LocaleKeys.haveAnAccount.tr()}${LocaleKeys.login.tr()}",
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

  void _registerPresses(BuildContext context) async {
    if (!AppValidator().checkValidateFormsKeys(forms: [_formKey])) return;
    context.read<RegisterBloc>().add(
      RegisterEvent(
        email: emailController.text,
        password: passwordController.text,
        confirmPassword: confirmPasswordController.text,
        phone: phoneController.text,
        name: nameController.text,
      ),
    );
  }

  void _registerListener(
    BuildContext context,
    BaseState<RegisterEntity> state,
  ) async {
    if (state.isError) {
      showSnackBar(context, state.errorMessage);
    }
    if (state.isSuccess) {
      showSnackBar(context, state.data!.message);
      context.pushNamed(VerifyCodeRoute.name, extra: phoneController.text);
    }
  }
}
