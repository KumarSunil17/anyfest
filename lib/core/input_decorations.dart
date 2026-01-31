import 'package:flutter/material.dart';

mixin AppDecorations {
  static InputDecoration inputDecoration({String? hint}) => InputDecoration(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey),
    ),
    hintText: hint,
    filled: true,
    fillColor: Colors.white,
  );
}
