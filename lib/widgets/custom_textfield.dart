import 'package:flutter/material.dart';

class CustomFormTextfield extends StatelessWidget {
  const CustomFormTextfield({
    super.key,
    this.hintText,
    this.onChanged,
    this.obscureText = false,
  });
  final String? hintText;
  final bool obscureText;
  final Function(String value)? onChanged;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      validator: (value) {
        if (value!.isEmpty) {
          return "Field id required";
        }
      },
      onChanged: onChanged,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.white),

        border: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
      ),
    );
  }
}
