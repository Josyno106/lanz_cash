import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lanz_cash/core/enums/field_type.dart';

class TextFields {
  static Widget get({
    required FieldType type,
    required TextEditingController controller,
    String? hint,
  }) {
    switch (type) {
      case FieldType.phone:
        return TextField(
          controller: controller,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: "Phone Number",
            hintText: hint ?? "0712 345 678",
            prefixIcon: const Icon(Icons.phone),
          ),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        );

      case FieldType.password:
        return TextField(
          controller: controller,
          obscureText: true,
          decoration: InputDecoration(
            labelText: "Password",
            prefixIcon: const Icon(Icons.lock),
          ),
        );

      case FieldType.email:
        return TextField(
          controller: controller,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: "Email Address",
            prefixIcon: const Icon(Icons.email),
          ),
        );

      default:
        return TextField(
          controller: controller,
          decoration: InputDecoration(labelText: hint ?? "Enter text"),
        );
    }
  }
}
