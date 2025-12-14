import 'package:flutter/material.dart';

class NameField extends StatelessWidget {
  const NameField({
    super.key,
    required this.controller,
    required this.labelText,
    this.textInputAction = TextInputAction.done,
  });

  final TextEditingController controller;
  final String labelText;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white38,
      ),

      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: TextField(
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Colors.teal[900],
          fontWeight: FontWeight.bold,
        ),

        controller: controller,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Colors.teal[800],
            fontWeight: FontWeight.bold,
          ),
          border: InputBorder.none,
        ),
        keyboardType: TextInputType.name,
        textInputAction: textInputAction,
      ),
    );
  }
}
