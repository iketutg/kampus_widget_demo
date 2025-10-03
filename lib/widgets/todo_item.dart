import 'package:flutter/material.dart';

class TodoItem extends StatelessWidget {
  final int id;
  final String title;
  final bool completed;

  const TodoItem({
    super.key,
    required this.id,
    required this.title,
    required this.completed,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Text(id.toString())),
      title: Text(title),
      trailing: Icon(
        completed ? Icons.check_circle : Icons.cancel,
        color: completed ? Colors.green : Colors.red,
      ),
    );
  }
}
