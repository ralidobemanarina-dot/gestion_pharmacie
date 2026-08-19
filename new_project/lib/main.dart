import 'dart:ui';

import 'package:flutter/material.dart';
void main() {
  runApp(const TodoApp());

}
class TodoApp extends StatelessWidget {
  const TodoApp({super.key});
  @override
  Widget build(BuildContext context){
  return MaterialApp(
    title: 'Todo List',
    theme: ThemeData(primarySwatch: Colors.blue),
    home: const TodoHomePage(),
    );
  }
}
class Task {
  String title;
  bool isDone;
  Task({required this.title, this.isDone = false});
 }
class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});
  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}
class _TodoHomePageState extends State<TodoHomePage> {
  final List<Task> _tasks = [];
  final TextEditingController _controller = TextEditingController();
  void _addTask() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _tasks.add(Task(title: text));
    });
    _controller.clear();
  }
  void _toggleTask(int index) {
    setState(() {
      _tasks[index].isDone = !_tasks[index].isDone;
    });
  }
  void _deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma To-Do List')),
      body: Column(children: [Padding(padding: const EdgeInsets.all(12.0),
      child: Row(children: [Expanded(child: TextField(controller: _controller,decoration: const InputDecoration(
        hintText: 'Nouvelle tache...',border: OutlineInputBorder(),
              ),
            onSubmitted: (_)=> _addTask(),
            ),
          ),
          const SizedBox(width: 8),ElevatedButton(onPressed: _addTask, child: const Text('Ajouter'),
                 ),
                ],
              ),
            ),
          Expanded(child: _tasks.isEmpty ? const Center(child: Text('Aucune tache pour le moment')):ListView.builder(itemCount: _tasks.length,
          itemBuilder: (context, index) {
            final task = _tasks[index];
            return ListTile(leading: Checkbox(value: task.isDone,onChanged: (_) => _toggleTask(index),
                    ),
                    title: Text(task.title,style: TextStyle(decoration: task.isDone?
                    TextDecoration.lineThrough:TextDecoration.none,),
                       ),
                       trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red),
                       onPressed: () => _deleteTask(index),
                       ),
                   );
             },
          ),
         ),
        ],
       ),
     );
   }
  }
  