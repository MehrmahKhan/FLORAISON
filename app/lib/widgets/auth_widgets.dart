import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'app_scaffold.dart';
import 'plant_art.dart';

// Layout used by Welcome, Log in and Sign up.
// Phone: just the form. Laptop: green brand panel on the left, form on the right.
class AuthLayout extends StatelessWidget {
  final Widget child;

  const AuthLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (isWide(context)) {
      return Scaffold(
        body: Row(
          children: [
            const Expanded(flex: 5, child: BrandPanel()),
            Expanded(
              flex: 4,
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(40),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: child,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class BrandPanel extends StatelessWidget {
  const BrandPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.greenDeep,
      padding: const EdgeInsets.all(56),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              PlantSprig(
                width: 26,
                height: 30,
                stemColor: AppColors.leafPaler,
                leafColor: AppColors.leafPale,
                leafColorAlt: AppColors.leafPaler,
              ),
              SizedBox(width: 10),
              Text(
                'Floraison',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          Spacer(),
          PlantSprig(
            width: 160,
            height: 220,
            stemColor: AppColors.leafPaler,
            leafColor: AppColors.leafPale,
            leafColorAlt: AppColors.leafPaler,
          ),
          SizedBox(height: 32),
          Text(
            'Know your plants,\nfrom seed to flower.',
            style: TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.w800,
              height: 1.15,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 14),
          SizedBox(
            width: 440,
            child: Text(
              'Identify plants, check their health, follow their growth and plan crosses, all in one place.',
              style: TextStyle(fontSize: 16, height: 1.5, color: Color(0xFFCFE3D4)),
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }
}

// Labelled text box. For passwords it adds an eye button to show or hide.
class AuthTextField extends StatefulWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?) validator;
  final bool isPassword;
  final TextInputType keyboardType;

  const AuthTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.validator,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _hidden = true;

  OutlineInputBorder _border(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget? eyeButton;
    bool obscure = false;
    if (widget.isPassword) {
      obscure = _hidden;
      IconData icon = Icons.visibility_outlined;
      String tip = 'Hide password';
      if (_hidden) {
        icon = Icons.visibility_off_outlined;
        tip = 'Show password';
      }
      eyeButton = IconButton(
        tooltip: tip,
        icon: Icon(icon, color: AppColors.muted),
        onPressed: () {
          setState(() {
            _hidden = !_hidden;
          });
        },
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          obscureText: obscure,
          keyboardType: widget.keyboardType,
          style: const TextStyle(fontSize: 15),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: const TextStyle(color: AppColors.navInactive),
            filled: true,
            fillColor: AppColors.card,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: _border(AppColors.border, 1),
            enabledBorder: _border(AppColors.border, 1),
            focusedBorder: _border(AppColors.green, 1.5),
            errorBorder: _border(AppColors.red, 1),
            focusedErrorBorder: _border(AppColors.red, 1.5),
            suffixIcon: eyeButton,
          ),
        ),
      ],
    );
  }
}

// Secondary button with a green outline.
class OutlineActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const OutlineActionButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.green,
          side: const BorderSide(color: AppColors.green, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
        ),
        child: Text(label),
      ),
    );
  }
}

// Simple checks for the forms. These run on the phone before anything is sent.
String? validateName(String? value) {
  String text = '';
  if (value != null) {
    text = value.trim();
  }
  if (text.isEmpty) {
    return 'Enter your name';
  }
  return null;
}

String? validateEmail(String? value) {
  String text = '';
  if (value != null) {
    text = value.trim();
  }
  if (text.isEmpty) {
    return 'Enter your email';
  }
  if (!text.contains('@') || !text.contains('.')) {
    return 'That email does not look right';
  }
  return null;
}

String? validatePassword(String? value) {
  String text = '';
  if (value != null) {
    text = value;
  }
  if (text.isEmpty) {
    return 'Enter your password';
  }
  if (text.length < 6) {
    return 'Use at least 6 characters';
  }
  return null;
}
