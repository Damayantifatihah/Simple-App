import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_providers.dart';
import '../models/todo.dart';

class TodoItem extends StatelessWidget {
  final int index;
  final Todo todo;

  const TodoItem({super.key, required this.index, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // 🔲 Tombol ceklis kotak pink
          GestureDetector(
            onTap: () => context.read<TodoProvider>().toggleTodo(index),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: todo.isDone ? Colors.pink : Colors.white,
                border: Border.all(color: Colors.pink, width: 2),
                borderRadius: BorderRadius.circular(6), // ⬅ kotak
              ),
              child: todo.isDone
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : null,
            ),
          ),
          const SizedBox(width: 12),

          // 📝 Judul tugas
          Expanded(
            child: Text(
              todo.title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: todo.isDone ? Colors.grey : Colors.black,
                decoration: todo.isDone
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
          ),

          // ❌ Tombol hapus
          IconButton(
            icon: const Icon(Icons.close, color: Colors.redAccent, size: 20),
            onPressed: () {
              context.read<TodoProvider>().removeTodo(index);
            },
          ),
        ],
      ),
    );
  }
}
