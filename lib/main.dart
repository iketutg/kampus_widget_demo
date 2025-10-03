import 'package:flutter/material.dart';
import 'package:widget_demo/widgets/todo_list.dart';

void main() {
  runApp(const MyApp());
}

//widget ini tidak punya state yang berubah (stateless).
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    //widget pembungkus seluruh aplikasi (set tema, routing, title).
    return MaterialApp(
      title: 'Contoh Widget',
      theme: ThemeData(primarySwatch: Colors.blue),
      //kerangka layout utama dari aplikasi (punya appBar, body, floatingActionButton, dll).
      home: Scaffold(
        //header bar di atas layar.
        appBar: AppBar(title: const Text("Todo")),
        //widget yang akan menampilkan daftar todo (isi body).
        body: const TodoList(),
      ),
    );
  }
}

/*

Summary : 
main → jalankan aplikasi dengan runApp().

MyApp → aplikasi utama (root) dengan tema & layout dasar (Scaffold).

TodoList → widget daftar todo (mengelola list data dan looping ke TodoItem).

TodoItem → widget 1 item todo (id, title, status).



MaterialApp → object utama aplikasi (root).

ThemeData → object tema.

Scaffold → layout kerangka.

AppBar → header bar.

Text → widget text sederhana.

TodoList → custom widget buatan kita.
*/
