import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductModel {
  final int id;
  final String name;
  final double tpVat;
  final String packSize;
  final String bonus;
  final String group;
  final Color groupColor; // Assigned background color based on group

  RxInt quantity;
  late TextEditingController textController;
  late FocusNode focusNode;

  ProductModel({
    required this.id,
    required this.name,
    required this.tpVat,
    required this.packSize,
    required this.bonus,
    required this.group,
    required this.groupColor,
    int initialQuantity = 0,
  }) : quantity = initialQuantity.obs {
    textController = TextEditingController(text: initialQuantity == 0 ? '0' : initialQuantity.toString());
    focusNode = FocusNode();

    // Professionally handling focus changes for hint texts and standard '0' behavior
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        if (textController.text == '0') {
          textController.text = ''; // Clear out the 0 for clean typing
        }
      } else {
        if (textController.text.isEmpty) {
          textController.text = '0'; // Revert back to standard 0 if left blank
          quantity.value = 0;
        } else {
          // Safeguard parsing
          quantity.value = int.tryParse(textController.text) ?? 0;
        }
      }
    });
  }

  // Memory management
  void dispose() {
    textController.dispose();
    focusNode.dispose();
  }
}