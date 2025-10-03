import 'package:flutter/material.dart';

import 'todo_item.dart';

class TodoList extends StatelessWidget {
  const TodoList({super.key});

  @override
  Widget build(BuildContext context) {
    // data dummy sederhana
    final todos = [
      {"id": 1, "title": "Belajar Flutter", "completed": true},
      {"id": 2, "title": "Buat Widget sederhana", "completed": false},
      {"id": 3, "title": "Integrasi API", "completed": false},
    ];

    return ListView(
      children: todos
          .map(
            (t) => TodoItem(
              id: t["id"] as int,
              title: t["title"] as String,
              completed: t["completed"] as bool,
            ),
          )
          .toList(),
    );
  }
}
