import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TodoCounterScreen extends StatefulWidget {
  const TodoCounterScreen({super.key});

  @override
  State<TodoCounterScreen> createState() => _TodoCounterScreenState();
}

class _TodoCounterScreenState extends State<TodoCounterScreen> {
  int _counter = 0;
  List<String> _tasks = [];
  final TextEditingController _taskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData(); // Task 2: Retrieve data on app restart
  }

  // --- Task 2: Persistent Storage Logic ---
  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = prefs.getInt('counter') ?? 0;
      _tasks = prefs.getStringList('tasks') ?? [];
    });
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('counter', _counter);
    await prefs.setStringList('tasks', _tasks);
  }

  // --- Task 1: State Management (setState) ---
  void _incrementCounter() {
    setState(() => _counter++);
    _saveData();
  }

  void _decrementCounter() {
    setState(() => _counter--);
    _saveData();
  }

  // --- Task 3: Simple List App Logic ---
  void _addTask() {
    if (_taskController.text.isNotEmpty) {
      setState(() {
        _tasks.add(_taskController.text);
        _taskController.clear();
      });
      _saveData();
    }
  }

  void _deleteTask(int index) {
    setState(() => _tasks.removeAt(index));
    _saveData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Week 2: State & Storage")),
      body: Column(
        children: [
          // Counter Section
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Counter Value: $_counter",
                    style: const TextStyle(fontSize: 18),
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: _decrementCounter,
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      IconButton(
                        onPressed: _incrementCounter,
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // To-Do Input Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: const InputDecoration(
                      hintText: "Enter a new task",
                    ),
                  ),
                ),
                IconButton(onPressed: _addTask, icon: const Icon(Icons.add)),
              ],
            ),
          ),

          // Task 3: Display tasks in a ListView
          Expanded(
            child: ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.check_circle_outline),
                  title: Text(_tasks[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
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
