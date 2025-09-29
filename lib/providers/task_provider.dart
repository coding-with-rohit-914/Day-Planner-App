import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void updateTask(String id, Task updatedTask) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  void toggleTaskCompletion(String id) {
    final index = _tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        isCompleted: !_tasks[index].isCompleted,
      );
      notifyListeners();
    }
  }

  List<Task> getTasksForDate(DateTime date) {
    return _tasks
        .where((task) =>
            task.date.year == date.year &&
            task.date.month == date.month &&
            task.date.day == date.day)
        .toList();
  }

  List<Task> getTasksForTimeSlot(DateTime date, TimeOfDay time) {
    return _tasks.where((task) {
      final taskDate = task.date;
      final isSameDate = taskDate.year == date.year &&
          taskDate.month == date.month &&
          taskDate.day == date.day;

      if (!isSameDate) return false;

      final taskStart = task.startTime;
      final taskEnd = task.endTime;

      final currentTimeInMinutes = time.hour * 60 + time.minute;
      final taskStartInMinutes = taskStart.hour * 60 + taskStart.minute;
      final taskEndInMinutes = taskEnd.hour * 60 + taskEnd.minute;

      return currentTimeInMinutes >= taskStartInMinutes &&
          currentTimeInMinutes < taskEndInMinutes;
    }).toList();
  }
}
