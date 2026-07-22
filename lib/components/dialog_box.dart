import 'package:flutter/material.dart';
import 'package:todo_app/components/button.dart';

class DialogBox extends StatelessWidget {
  final dynamic controller;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const DialogBox({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hint: Text("Add a new task"),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: MyButton(text: "Save", onPressed: onSave),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: MyButton(text: "Cancel", onPressed: onCancel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
