import 'package:flutter/material.dart';

class TodoItem extends StatelessWidget {
  TodoItem(this.text, this.done);

  final String text;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Text(text);
  }
}
