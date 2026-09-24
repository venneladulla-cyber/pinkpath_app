import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/responsive.dart';

/// A pill-shaped, white text field with a leading icon, used across the
/// Sign Up and Login screens (matches the mockup's input style).
class RoundedTextField extends StatefulWidget {
  final String hintText;
  final IconData prefixIcon;
  final bool isPassword;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const RoundedTextField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  State<RoundedTextField> createState() => _RoundedTextFieldState();
}

class _RoundedTextFieldState extends State<RoundedTextField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword ? _obscure : false,
      keyboardType: widget.keyboardType,
      validator: widget.validator,
      style: TextStyle(color: Colors.black87, fontSize: r.font(14)),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.inputFill,
        hintText: widget.hintText,
        hintStyle: TextStyle(color: AppColors.hintGrey, fontSize: r.font(14)),
        prefixIcon: Icon(widget.prefixIcon,
            color: AppColors.hintGrey, size: r.font(22)),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _obscure ? Icons.visibility_off : Icons.visibility,
                  color: AppColors.hintGrey,
                  size: r.font(22),
                ),
                onPressed: () => setState(() => _obscure = !_obscure),
              )
            : null,
        contentPadding: EdgeInsets.symmetric(
          vertical: r.font(16),
          horizontal: r.font(20),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(r.font(30)),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
