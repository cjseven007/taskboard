import 'package:taskboard/models/task.dart';

class TaskController {
  final List<Task> tasks = [
    Task(
      title: 'Learn Flutter Widgets',
      description: 'Understand Text, Container, Row and Column',
      priority: 'Low',
    ),
    Task(
      title: 'Build TaskBoard App',
      description: 'Create a mini CRUD app using MVC',
      priority: 'Medium',
    ),
    Task(
      title: 'Submit Assignment',
      description: 'Complete your work before the deadline',
      priority: 'High',
    ),
  ];

  void addTask(Task newTask) {
    tasks.add(newTask);
  }

  void updateTask(int index, Task selectedTask) {
    tasks[index] = selectedTask;
  }

  void deleteTask(int index) {
    tasks.removeAt(index);
  }

  void toggleTaskStatus(int index) {
    tasks[index].isCompleted = !tasks[index].isCompleted;
  }

  int get totalTasks {
    return tasks.length;
  }

  int get totalCompletedTasks {
    return tasks.where((task) => task.isCompleted).length;
  }

  int get totalPendingTasks {
    return tasks.where((task) => !task.isCompleted).length;
  }
}
