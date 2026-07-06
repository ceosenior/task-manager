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
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isError = false;
  String _errorMessage = '';

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signInAnonymously() async {
    await context.read<LoginCubit>().signInAnonymously(context: context);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    context.read<LoginCubit>().login(
          email: _emailController.text,
          password: _passwordController.text,
          context: context,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: AuthScreenBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AuthTopWidget(title: 'Xush kelibsiz!'),
            const SizedBox(height: 32),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTextFieldWidget(
                    validator: FormValidators.email,
                    text: 'Email',
                    controller: _emailController,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: CustomTextFieldWidget(
                      validator: FormValidators.password,
                      text: 'Parol',
                      controller: _passwordController,
                      isPassword: true,
                    ),
                  ),
                ],
              ),
            ),
            BlocListener<LoginCubit, LoginState>(
              listener: (context, state) {
                if (state is LoginErrorState) {
                  setState(() {
                    _errorMessage = state.error ?? 'Kirish amalga oshmadi';
                    _isError = true;
                  });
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
                  padding: const EdgeInsets.symmetric(vertical: 10),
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
            BlocBuilder<LoginCubit, LoginState>(
              builder: (context, state) {
                return AppButton(
                  onPressed: _submit,
                  text: state is LoginLoadingState ? 'Yuklanmoqda...' : 'Kirish',
                  isLoading: state is LoginLoadingState,
                );
              },
            ),
            LoginAnotherOptionsWidget(
              anonymousTap: _signInAnonymously,
              isRegisterScreen: false,
              signInOrUpNavigation: () {
                context.pushReplacement(AppRoutes.instance.register);
              },
            ),
          ],
        ),
      ),
    );
  }
}
