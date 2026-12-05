import 'package:flutter/material.dart';

import '../routes.dart';
import '../theme/app_colors.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/common.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _logIn() {
    FormState? form = _formKey.currentState;
    if (form == null) {
      return;
    }
    if (!form.validate()) {
      return;
    }
    // TODO: check the email and password with the backend once it exists.
    showNote(context, 'Welcome back!');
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
              'Welcome back',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            const Text(
              'Log in to see your garden.',
              style: TextStyle(fontSize: 15, color: AppColors.mutedDark),
            ),
            const SizedBox(height: 28),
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
              hint: 'Your password',
              controller: _passwordController,
              validator: validatePassword,
              isPassword: true,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  showNote(context, 'Password reset is coming soon.');
                },
                child: const Text(
                  'Forgot password?',
                  style: TextStyle(color: AppColors.green, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 8),
            PrimaryButton(label: 'Log in', color: AppColors.pink, onPressed: _logIn),
            const SizedBox(height: 22),
            const Row(
              children: [
                Expanded(child: Divider(color: AppColors.border)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text('or', style: TextStyle(color: AppColors.muted)),
                ),
                Expanded(child: Divider(color: AppColors.border)),
              ],
            ),
            const SizedBox(height: 22),
            OutlineActionButton(
              label: 'Continue with Google',
              onPressed: () {
                showNote(context, 'Google sign in is coming soon.');
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('New here?', style: TextStyle(color: AppColors.mutedDark)),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, AppRoutes.signup);
                  },
                  child: const Text(
                    'Create an account',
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
