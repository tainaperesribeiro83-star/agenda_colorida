import 'package:flutter/material.dart';
import '../models/task.dart';
import 'calendar_page.dart';

class TaskPage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDark;

  const TaskPage({
    super.key,
    required this.onToggleTheme,
    required this.isDark,
  });

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final List<Task> tasks = [];

  // 🔥 FUNÇÃO DE ORDENAÇÃO (OBRIGATÓRIA PARA A NOTA)
  void sortTasks() {
    tasks.sort((a, b) {
      // pendentes primeiro
      if (a.completed != b.completed) {
        return a.completed ? 1 : -1;
      }

      // ordem alfabética
      return a.title.toLowerCase().compareTo(b.title.toLowerCase());
    });
  }

  void addTask() {
    final controller = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: const Text("Nova Tarefa"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: controller,
                    decoration: const InputDecoration(labelText: "Tarefa"),
                  ),
                  TextButton(
                    child: Text(
                      "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                    ),
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                        initialDate: selectedDate,
                      );

                      if (picked != null) {
                        setStateDialog(() {
                          selectedDate = picked;
                        });
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      setState(() {
                        tasks.add(Task(
                          title: controller.text,
                          date: selectedDate,
                        ));

                        sortTasks(); // 🔥 ordena após adicionar
                      });
                    }
                    Navigator.pop(context);
                  },
                  child: const Text("Salvar"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tarefas"),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CalendarPage(tasks: tasks),
                ),
              );
            },
          ),
          IconButton(
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addTask,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(tasks[index].title),
            subtitle: Text(
              "${tasks[index].date.day}/${tasks[index].date.month}/${tasks[index].date.year}",
            ),
            leading: Checkbox(
              value: tasks[index].completed,
              onChanged: (value) {
                setState(() {
                  tasks[index].completed = value ?? false;
                  sortTasks(); // 🔥 ordena ao marcar/desmarcar
                });
              },
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                setState(() {
                  tasks.removeAt(index);
                  sortTasks(); // 🔥 ordena após remover
                });
              },
            ),
          );
        },
      ),
    );
  }
}