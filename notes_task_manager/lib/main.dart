import 'package:flutter/material.dart';

void main() {
  runApp(const NotesTaskManagerApp());
}

class NotesTaskManagerApp extends StatelessWidget {
  const NotesTaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Offline Notes & Task Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F4C81)),
        useMaterial3: true,
      ),
      home: const NotesTaskScreen(),
    );
  }
}

class _TaskItem {
  _TaskItem({required this.title, this.done = false});

  final String title;
  bool done;
}

enum _Filter { all, active, done }

class NotesTaskScreen extends StatefulWidget {
  const NotesTaskScreen({super.key});

  @override
  State<NotesTaskScreen> createState() => _NotesTaskScreenState();
}

class _NotesTaskScreenState extends State<NotesTaskScreen> {
  final TextEditingController _controller = TextEditingController();
  _Filter _filter = _Filter.all;

  final List<_TaskItem> _tasks = [
    _TaskItem(title: 'Verify all 4 Flutter apps on GitHub', done: true),
    _TaskItem(title: 'Prepare TAU-CSC 307 demo notes', done: false),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addTask() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _tasks.insert(0, _TaskItem(title: text));
      _controller.clear();
    });
  }

  List<_TaskItem> get _filteredTasks {
    switch (_filter) {
      case _Filter.active:
        return _tasks.where((t) => !t.done).toList();
      case _Filter.done:
        return _tasks.where((t) => t.done).toList();
      case _Filter.all:
        return _tasks;
    }
  }

  @override
  Widget build(BuildContext context) {
    final remaining = _tasks.where((t) => !t.done).length;
    final visible = _filteredTasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes & Task Manager'),
        actions: [
          IconButton(
            tooltip: 'Clear completed',
            onPressed: () => setState(() => _tasks.removeWhere((t) => t.done)),
            icon: const Icon(Icons.cleaning_services_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Add a note or task...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTask(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _addTask,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                SegmentedButton<_Filter>(
                  segments: const [
                    ButtonSegment(value: _Filter.all, label: Text('All')),
                    ButtonSegment(value: _Filter.active, label: Text('Active')),
                    ButtonSegment(value: _Filter.done, label: Text('Done')),
                  ],
                  selected: {_filter},
                  onSelectionChanged: (val) => setState(() => _filter = val.first),
                ),
                const Spacer(),
                Text('$remaining left'),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: visible.length,
              itemBuilder: (context, index) {
                final item = visible[index];
                return Card(
                  child: ListTile(
                    leading: Checkbox(
                      value: item.done,
                      onChanged: (v) => setState(() => item.done = v ?? false),
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        decoration: item.done ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => setState(() => _tasks.remove(item)),
                    ),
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