import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String? label;
  final bool obscure;
  TextEditingController? controller;
  CustomTextField(
      {super.key,
      required this.label,
      this.obscure = false,
      required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey[400],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide.none,
        ),
      ),
      obscureText: obscure,
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final Function()? onTap;
  Color color;
  CustomButton(
      {super.key, required this.text, this.onTap, this.color = Colors.black});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 50,
      minWidth: double.infinity,
      color: color,
      textColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      onPressed: onTap,
      child: Text(text),
    );
  }
}