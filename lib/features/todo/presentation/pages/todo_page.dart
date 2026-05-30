import 'package:flutter/material.dart';
import '../../domain/todo_model.dart';
import '../../data/isar_service.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final IsarService _isarService = IsarService();
  final TextEditingController _textController = TextEditingController();
  
  // Variabel untuk menyimpan pilihan dropdown prioritas
  String _selectedPriority = 'Sedang'; 

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) {
        // Kita pakai StatefulBuilder agar Dropdown bisa berubah saat di-klik di dalam Pop-up
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text("Catatan Baru"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _textController,
                    decoration: const InputDecoration(hintText: "Mau ngerjain apa hari ini?"),
                  ),
                  const SizedBox(height: 16),
                  // DROPDOWN PILIHAN PRIORITAS
                  DropdownButtonFormField<String>(
                    initialValue: _selectedPriority,
                    decoration: const InputDecoration(labelText: 'Tingkat Prioritas'),
                    items: ['Tinggi', 'Sedang', 'Rendah']
                        .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                        .toList(),
                    onChanged: (value) {
                      setStateDialog(() {
                        _selectedPriority = value!;
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    if (_textController.text.isNotEmpty) {
                      final newTodo = Todo()
                        ..title = _textController.text
                        ..isCompleted = false
                        ..prioritas = _selectedPriority; // MASUKKAN PRIORITAS KE DATABASE
                        
                      _isarService.saveTodo(newTodo);
                      
                      // Bersihkan form setelah disimpan
                      _textController.clear();
                      _selectedPriority = 'Sedang';
                    }
                    Navigator.pop(context);
                  },
                  child: const Text("Simpan"),
                ),
              ],
            );
          }
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Offline-First Notes')),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<Todo>>(
        stream: _isarService.listenToTodos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final todos = snapshot.data ?? [];
          
          if (todos.isEmpty) {
            return const Center(child: Text("Belum ada catatan."));
          }

          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];
              
              // Memberikan warna teks sesuai prioritas
              Color priorityColor = Colors.grey;
              if (todo.prioritas == 'Tinggi') priorityColor = Colors.red;
              if (todo.prioritas == 'Sedang') priorityColor = Colors.orange;
              if (todo.prioritas == 'Rendah') priorityColor = Colors.green;

              return Card(
                child: ListTile(
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      decoration: todo.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  // TAMPILKAN PRIORITAS SEBAGAI SUBTITLE
                  subtitle: Text(
                    'Prioritas: ${todo.prioritas}',
                    style: TextStyle(color: priorityColor, fontWeight: FontWeight.bold),
                  ),
                  leading: Checkbox(
                    value: todo.isCompleted,
                    onChanged: (value) {
                      _isarService.updateTodoStatus(todo.id, value!);
                    },
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _isarService.deleteTodo(todo.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}