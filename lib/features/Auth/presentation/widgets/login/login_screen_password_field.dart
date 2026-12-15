import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/manager/validator.dart';

/// Password field with a show / hide toggle.
class LoginScreenPasswordField extends StatefulWidget {
  const LoginScreenPasswordField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  State<LoginScreenPasswordField> createState() =>
      _LoginScreenPasswordFieldState();
}

class _LoginScreenPasswordFieldState extends State<LoginScreenPasswordField> {
  static const double _lockIconSize = 18;
  static const double _visibilityIconSize = 20;
  static const String _obscuringCharacter = '*';

  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscurePassword,
      obscuringCharacter: _obscuringCharacter,
      decoration: InputDecoration(
        hintText: context.tr(AppStrings.password),
        prefixIcon: Assets.images.luckIcon.svg(
          width: _lockIconSize,
          height: _lockIconSize,
          fit: BoxFit.scaleDown,
        ),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_off : Icons.visibility,
            size: _visibilityIconSize,
          ),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
      ),
      validator: (pass) => Validator.validatePassword(pass, context),
    );
  }
}
