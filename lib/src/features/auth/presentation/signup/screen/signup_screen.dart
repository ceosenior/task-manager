import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../config/router/app_routes.dart';
import '../../../../../core/utils/form_validators.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../widget/auth_screen_body.dart';
import '../../widget/auth_top_widget.dart';
import '../../widget/custom_text_field_widget.dart';
import '../../widget/login_another_options_widget.dart';
import '../cubit/signup_cubit.dart';
import '../cubit/signup_state.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isError = false;
  String _errorMessage = '';

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    await context.read<SignupCubit>().signup(
          context: context,
          username: _usernameController.text,
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  Future<void> _signInAnonymously() async {
    await context.read<SignupCubit>().signInAnonymously(context: context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuthScreenBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AuthTopWidget(
              title: 'Ro\'yxatdan o\'tish',
              subtitle:
                  'Yangi hisob yarating\nyoki mehmon sifatida davom eting',
            ),
            const SizedBox(height: 32),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTextFieldWidget(
                    validator: FormValidators.requiredName,
                    text: 'Ism',
                    controller: _usernameController,
                  ),
                  const SizedBox(height: 16),
                  CustomTextFieldWidget(
                    validator: FormValidators.email,
                    text: 'Email',
                    controller: _emailController,
                  ),
                  const SizedBox(height: 16),
                  CustomTextFieldWidget(
                    validator: FormValidators.password,
                    text: 'Parol',
                    controller: _passwordController,
                    isPassword: true,
                  ),
                ],
              ),
            ),
            BlocListener<SignupCubit, SignupState>(
              listener: (context, state) {
                if (state is SignupErrorState) {
                  setState(() {
                    _errorMessage = state.error;
                    _isError = true;
                  });
                } else if (state is SignupSuccessState) {
                  _usernameController.clear();
                  _emailController.clear();
                  _passwordController.clear();
                } else {
                  setState(() {
                    _errorMessage = '';
                    _isError = false;
                  });
                }
              },
              child: Visibility(
                visible: _isError,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    _errorMessage,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            BlocBuilder<SignupCubit, SignupState>(
              builder: (context, state) {
                return AppButton(
                  onPressed: _submit,
                  text: state is SignupLoadingState
                      ? 'Yuklanmoqda...'
                      : 'Ro\'yxatdan o\'tish',
                  isLoading: state is SignupLoadingState,
                );
              },
            ),
            LoginAnotherOptionsWidget(
              anonymousTap: _signInAnonymously,
              isRegisterScreen: true,
              signInOrUpNavigation: () {
                context.pushReplacement(AppRoutes.instance.login);
              },
            ),
          ],
        ),
      ),
    );
  }
}
