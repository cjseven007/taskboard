import 'package:flutter/material.dart';
import 'package:taskboard/controllers/task_controller.dart';
import 'package:taskboard/models/task.dart';
import 'package:taskboard/views/task_form_view.dart';
import 'package:taskboard/views/widgets/stat_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TaskController controller = TaskController();

  Future<void> _addTask() async {
    final Task? newTask = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TaskFormView()),
    );

    if (newTask != null) {
      setState(() {
        controller.addTask(newTask);
      });
    }
  }

  Future<void> _editTask(int index) async {
    final Task selectedTask = controller.tasks[index];

    final Task? updatedTask = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TaskFormView(task: selectedTask)),
    );

    if (updatedTask != null) {
      setState(() {
        controller.updateTask(index, updatedTask);
      });
    }
  }

  Color _getPriorityColor(String priority) {
    if (priority == 'Low') {
      return Colors.green;
    } else if (priority == 'Medium') {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  IconData _getPriorityIcon(String priority) {
    if (priority == 'Low') {
      return Icons.flag;
    } else if (priority == 'Medium') {
      return Icons.priority_high;
    } else {
      return Icons.warning;
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Task> tasks = controller.tasks;
    return Scaffold(
      appBar: AppBar(title: Text("TaskBoard"), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _addTask();
        },
        child: Icon(Icons.add),
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            _buildHeaderCard(),
            const SizedBox(height: 12),
            _buildStatsRow(),
            const SizedBox(height: 12),
            Expanded(
              child: tasks.isEmpty ? _buildEmptyState() : _buildTaskList(tasks),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome to TaskBoard',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Manage your tasks and stay productive.',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: StatCard(
            title: 'Total',
            value: controller.totalTasks.toString(),
            icon: Icons.list_alt,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            title: 'Completed',
            value: controller.totalCompletedTasks.toString(),
            icon: Icons.check_circle,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            title: 'Pending',
            value: controller.totalPendingTasks.toString(),
            icon: Icons.pending_actions,
          ),
        ),
      ],
    );
  }

  Widget _buildTaskList(List<Task> tasks) {
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final Task task = tasks[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Checkbox(
              value: task.isCompleted,
              onChanged: (value) {
                setState(() {
                  controller.toggleTaskStatus(index);
                });
              },
            ),
            title: Text(
              task.title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                decoration: task.isCompleted
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(task.description),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _getPriorityColor(
                      task.priority,
                    ).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getPriorityIcon(task.priority),
                        size: 16,
                        color: _getPriorityColor(task.priority),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        task.priority,
                        style: TextStyle(
                          color: _getPriorityColor(task.priority),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            trailing: PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'edit') {
                  _editTask(index);
                } else if (value == 'delete') {
                  setState(() {
                    controller.deleteTask(index);
                  });
                }
              },
              itemBuilder: (context) {
                return const [
                  PopupMenuItem(value: 'edit', child: Text('Edit')),
                  PopupMenuItem(value: 'delete', child: Text('Delete')),
                ];
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.task_alt, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No tasks yet!',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'Tap the New Task button to add your first task.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
