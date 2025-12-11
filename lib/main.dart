import 'package:flutter/material.dart';

void main() {
  runApp(const TaskApp());
}

/// Root app
class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartTask Tool',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0A0018),
      ),
      home: LoginScreen(),
    );
  }
}

/// ---------------------------------------------------------
/// LOGIN SCREEN
/// ---------------------------------------------------------
class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF140022),
      body: Center(
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF1A0036),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "SmartTask Tool",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Collaborate. Track. Achieve.",
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: userController,
                decoration: const InputDecoration(
                  labelText: "Username",
                  hintText: "Enter username",
                  filled: true,
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                  hintText: "Enter password",
                  filled: true,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => ProjectListScreen()),
                    );
                  },
                  child: const Text("Log In"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------
/// PROJECT LIST SCREEN
/// ---------------------------------------------------------
class ProjectListScreen extends StatelessWidget {
  ProjectListScreen({super.key});

  final List<String> projects = [
    "School Tasks",
    "Work Tasks",
    "Personal Goals",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Your Projects"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
            child: const Text(
              "Logout",
              style: TextStyle(color: Colors.tealAccent),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final name = projects[index];
          return Card(
            color: const Color(0xFF1A0036),
            child: ListTile(
              title: Text(name, style: const TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TaskBoardScreen(projectName: name),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// ---------------------------------------------------------
/// TASK MODEL
/// ---------------------------------------------------------
enum TaskStatus { todo, inProgress, done }

class Task {
  String name;
  TaskStatus status;

  Task(this.name, this.status);
}

/// ---------------------------------------------------------
/// TASK BOARD SCREEN
/// ---------------------------------------------------------
class TaskBoardScreen extends StatefulWidget {
  final String projectName;

  const TaskBoardScreen({super.key, required this.projectName});

  @override
  State<TaskBoardScreen> createState() => _TaskBoardScreenState();
}

class _TaskBoardScreenState extends State<TaskBoardScreen> {
  late List<Task> tasks;
  final TextEditingController _taskController = TextEditingController();

  /// Different starter tasks for each project
  List<Task> _initialTasksFor(String projectName) {
    switch (projectName) {
      case "School Tasks":
        return [
          Task("Finish Math Homework", TaskStatus.todo),
          Task("Study for CS Exam", TaskStatus.inProgress),
          Task("Submit English Essay", TaskStatus.done),
        ];
      case "Work Tasks":
        return [
          Task("Reply to client emails", TaskStatus.todo),
          Task("Update project report", TaskStatus.inProgress),
          Task("Submit weekly timesheet", TaskStatus.done),
        ];
      case "Personal Goals":
        return [
          Task("Go to the gym", TaskStatus.todo),
          Task("Read 10 pages", TaskStatus.inProgress),
          Task("Apply for internship", TaskStatus.done),
        ];
      default:
        return [];
    }
  }

  @override
  void initState() {
    super.initState();
    tasks = _initialTasksFor(widget.projectName);
  }

  List<Task> _tasksByStatus(TaskStatus status) {
    return tasks.where((t) => t.status == status).toList();
  }

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1A0036),
          title: const Text("Add Task"),
          content: TextField(
            controller: _taskController,
            decoration: const InputDecoration(hintText: "Enter task name"),
          ),
          actions: [
            TextButton(
              onPressed: () {
                _taskController.clear();
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                final text = _taskController.text.trim();
                if (text.isNotEmpty) {
                  setState(() {
                    tasks.add(Task(text, TaskStatus.todo));
                  });
                }
                _taskController.clear();
                Navigator.pop(context);
              },
              child: const Text(
                "Add",
                style: TextStyle(color: Colors.tealAccent),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTaskTile(Task task) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF2A004F),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(task.name, style: const TextStyle(color: Colors.white)),
          ),
          PopupMenuButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            itemBuilder: (_) => const [
              PopupMenuItem(value: "delete", child: Text("Delete")),
            ],
            onSelected: (value) {
              if (value == "delete") {
                setState(() {
                  tasks.remove(task);
                });
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDraggableTask(Task task) {
    return LongPressDraggable<Task>(
      data: task,
      feedback: Material(
        color: Colors.transparent,
        child: _buildTaskTile(task),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: _buildTaskTile(task)),
      child: _buildTaskTile(task),
    );
  }

  Widget _buildColumn(String title, TaskStatus status) {
    return Expanded(
      child: DragTarget<Task>(
        onAccept: (task) {
          setState(() {
            task.status = status;
          });
        },
        builder: (context, candidateData, rejectedData) {
          final columnTasks = _tasksByStatus(status);
          return Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1A0036),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView(
                    children: columnTasks
                        .map((task) => _buildDraggableTask(task))
                        .toList(),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(widget.projectName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // back to project list
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
              );
            },
            child: const Text(
              "Logout",
              style: TextStyle(color: Colors.tealAccent),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.tealAccent,
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add, color: Colors.black),
      ),
      body: Row(
        children: [
          _buildColumn("To Do", TaskStatus.todo),
          _buildColumn("In Progress", TaskStatus.inProgress),
          _buildColumn("Done", TaskStatus.done),
        ],
      ),
    );
  }
}
