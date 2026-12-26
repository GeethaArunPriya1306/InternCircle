import 'package:flutter/material.dart';

void main() => runApp(const TodoApp());

/// Data model: one task.
class Task {
  Task({required this.id, required this.title, this.isDone = false});

  final int id;
  final String title;
  bool isDone;
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const TodoScreen(),
    );
  }
}

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final List<Task> _tasks = [];
  final TextEditingController _controller = TextEditingController();
  int _nextId = 0;

  int get _remaining => _tasks.where((task) => !task.isDone).length;

  void _addTask() {
    final title = _controller.text.trim();
    if (title.isEmpty) return;
    setState(() => _tasks.add(Task(id: _nextId++, title: title)));
    _controller.clear();
  }

  void _toggleTask(Task task, bool? value) {
    setState(() => task.isDone = value ?? false);
  }

  void _deleteTask(Task task) {
    setState(() => _tasks.remove(task));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Deleted "${task.title}"')));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('To-Do List')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _addTask(),
                      decoration: const InputDecoration(
                        hintText: 'Enter a new task',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(onPressed: _addTask, child: const Text('Add')),
                ],
              ),
            ),
            Text(
              'Tasks remaining: $_remaining',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _tasks.isEmpty
                  ? const Center(child: Text('No tasks yet. Add one above.'))
                  : ListView.builder(
                      itemCount: _tasks.length,
                      itemBuilder: (context, index) => _buildTask(_tasks[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTask(Task task) {
    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => _deleteTask(task),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: CheckboxListTile(
        value: task.isDone,
        onChanged: (value) => _toggleTask(task, value),
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(
          task.title,
          style: task.isDone
              ? const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                )
              : null,
        ),
      ),
    );
  }
}
