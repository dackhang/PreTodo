import 'package:flutter/material.dart';
import 'package:pre_todo/utils/todo_list.dart';
import 'package:pre_todo/utils/helper_list.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();

  List toDoList = [];

  @override
  void initState() {
    super.initState();
    _loadTodoList();
  }

  Future<void> _loadTodoList() async {
    List list = await TodoStorage.loadTodoList();
    setState(() {
      toDoList = list;
    });
  }

  void checkBoxChanged(int index) {
    setState(() {
      toDoList[index][1] = !toDoList[index][1];
    });
    TodoStorage.saveTodoList(toDoList);
  }

  void saveNewTask() {
    if (_controller.text.isEmpty) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Error'),
            content: const Text('Please enter a task.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
      return;
    }
    setState(() {
      toDoList.add([_controller.text, false]);
      _controller.clear();
    });
    TodoStorage.saveTodoList(toDoList);
  }

  void deleteTask(int index) {
    setState(() {
      toDoList.removeAt(index);
    });
    TodoStorage.saveTodoList(toDoList);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade300,
      appBar: AppBar(
        title: const Text('Pre Todo'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Thông tin phiên bản',
            onPressed: () {
              showAboutDialog(
                context: context,
                applicationName: 'Pre Todo',
                applicationVersion: '0.1',
                applicationIcon: Image.asset(
                  'assets/icon/pretodo.png',
                  width: 40,
                  height: 40,
                ),
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 16),
                    child: Text(
                      'Pre Todo - Simple task management application.\nAuthor: Ness\nVersion: 0.1',                      style: TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: toDoList.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'assets/home/checklist1.png',
                          width: 140,
                          height: 140,
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          "What do you want to do today?",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Tap + to add your tasks",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: toDoList.length,
                    itemBuilder: (BuildContext context, index) {
                      return TodoList(
                        taskName: toDoList[index][0],
                        taskCompleted: toDoList[index][1],
                        onChanged: (value) => checkBoxChanged(index),
                        deleteFunction: (context) => deleteTask(index),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: "Add a new todo items",
                        filled: true,
                        fillColor: Colors.deepPurple.shade200,
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Colors.deepPurple,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Colors.deepPurple,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                ),
                FloatingActionButton(
                  onPressed: saveNewTask,
                  child: Icon(Icons.add),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}