import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_providers.dart';
import '../widgets/todo_item.dart';
import 'addTodo_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoProvider>().todos;

    return Scaffold(
      appBar: AppBar(title: const Text("To-Do Mini")),
      body: Column(
        children: [
          //  Tombol pindah halaman
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Tambah Tugas Baru"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () async {
                final newTask = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddTodoScreen()),
                );
                if (newTask != null) {
                  context.read<TodoProvider>().addTodo(newTask);
                }
              },
            ),
          ),

          // 🔘 Daftar tugas
          Expanded(
            child: todos.isEmpty
                ? const Center(child: Text("Belum ada tugas."))
                : ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      return TodoItem(index: index, todo: todos[index]);
                    },
                  ),
          ),
        ],
      ),

      
    );
  }
}
