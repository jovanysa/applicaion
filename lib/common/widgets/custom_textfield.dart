import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  const CustomTextfield({super.key, required this.controller, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextFormField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.black),),
      ),
      validator: (val) {
        
      },
      ),
    );
  }
}