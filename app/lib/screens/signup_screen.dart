import 'package:flutter/material.dart';

import '../routes.dart';
import '../theme/app_colors.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/common.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? _validateConfirm(String? value) {
    String text = '';
    if (value != null) {
      text = value;
    }
    if (text.isEmpty) {
      return 'Type your password again';
    }
    if (text != _passwordController.text) {
      return 'The passwords do not match';
    }
    return null;
  }

  void _createAccount() {
    FormState? form = _formKey.currentState;
    if (form == null) {
      return;
    }
    if (!form.validate()) {
      return;
    }
    // TODO: create the account on the backend once it exists.
    showNote(context, 'Account created. Welcome to Floraison!');
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (r) => false);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                tooltip: 'Back',
                icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                onPressed: () {
                  Navigator.maybePop(context);
                },
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Create your account',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            const Text(
              'It takes less than a minute.',
              style: TextStyle(fontSize: 15, color: AppColors.mutedDark),
            ),
            const SizedBox(height: 28),
            AuthTextField(
              label: 'Full name',
              hint: 'Your name',
              controller: _nameController,
              validator: validateName,
              keyboardType: TextInputType.name,
            ),
            const SizedBox(height: 16),
            AuthTextField(
              label: 'Email',
              hint: 'you@example.com',
              controller: _emailController,
              validator: validateEmail,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            AuthTextField(
              label: 'Password',
              hint: 'At least 6 characters',
              controller: _passwordController,
              validator: validatePassword,
              isPassword: true,
            ),
            const SizedBox(height: 16),
            AuthTextField(
              label: 'Confirm password',
              hint: 'Type it again',
              controller: _confirmController,
              validator: _validateConfirm,
              isPassword: true,
            ),
            const SizedBox(height: 26),
            PrimaryButton(
              label: 'Create account',
              color: AppColors.pink,
              onPressed: _createAccount,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Already have an account?',
                  style: TextStyle(color: AppColors.mutedDark),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, AppRoutes.login);
                  },
                  child: const Text(
                    'Log in',
                    style: TextStyle(color: AppColors.pinkDark, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
