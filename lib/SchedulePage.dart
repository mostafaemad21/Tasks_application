import 'package:flutter/material.dart';
import 'package:flutter_application_1/Database_heder.dart';
import 'package:flutter_application_1/MyListPage.dart';
import 'package:flutter_application_1/Task.dart';

class SchedulePage extends StatefulWidget {
  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  List<Task> tasks = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  
  Future<void> _loadTasks() async {
    setState(() {
      isLoading = true;
    });

    final loadedTasks = await DatabaseHelper.instance.getAllTasks();

    setState(() {
      tasks = loadedTasks;
      isLoading = false;
    });
  }

 
  Future<void> _addTask(Task task) async {
    final id = await DatabaseHelper.instance.insertTask(task);
    task.id = id;
    await _loadTasks();
  }

 
  Future<void> _updateTask(Task task) async {
    await DatabaseHelper.instance.updateTask(task);
    await _loadTasks();
  }

  
  Future<void> _deleteTask(int id) async {
    await DatabaseHelper.instance.deleteTask(id);
    await _loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF4C5FD5),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildDateSection(),
            SizedBox(height: 20),
            _buildTasksList(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MyListPage(
                onAddTask: (Task newTask) async {
                  await _addTask(newTask);
                },
              ),
            ),
          );
        },
        backgroundColor: const Color(0xFF4C5FD5),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }

  Widget _buildHeader() {
    return const Padding(
      padding: EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.arrow_back_ios, color: Colors.white),
          Text(
            'SCHEDULE',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Icon(Icons.calendar_today, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildDateSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Column(
              children: [
                Text(
                  '2',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'THU',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'TODAY LIST',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
              Text(
                '${tasks.length} tasks',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTasksList() {
    return Expanded(
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFFEEEEEE),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          'Time',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 2,
                          color: Color(0xFF4C5FD5),
                        ),
                      ],
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Events',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF4C5FD5),
                      ),
                    )
                  : tasks.isEmpty
                      ? const Center(
                          child: Text(
                            'No tasks yet!\nPress + to add',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(20),
                          itemCount: tasks.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                _buildTask(tasks[index], index),
                                const SizedBox(height: 15),
                              ],
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTask(Task task, int index) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          // Checkbox for marking task as done
          Checkbox(
            value: task.isDone,
            onChanged: (bool? value) async {
              task.isDone = value ?? false;
              await _updateTask(task);
            },
            activeColor: Colors.green,
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 50,
            child: Text(
              task.time,
              style: TextStyle(
                fontSize: 14,
                color: task.isDone ? Colors.grey : Colors.black,
                decoration: task.isDone ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: task.isDone ? Colors.grey : Colors.black,
                    decoration: task.isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  task.subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                    decoration: task.isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
              ],
            ),
          ),
          Icon(task.icon, color: task.iconColor, size: 20),
          const SizedBox(width: 10),
          IconButton(
            onPressed: () async {
              if (task.id != null) {
                await _deleteTask(task.id!);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Task deleted!'),
                    duration: Duration(seconds: 1),
                  ),
                );
              }
            },
            icon: const Icon(Icons.delete, color: Colors.red, size: 20),
          ),
        ],
      ),
    );
  }
}