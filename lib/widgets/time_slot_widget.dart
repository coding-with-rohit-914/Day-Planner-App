import 'package:flutter/material.dart';
import '../models/task.dart';
import 'task_tile.dart';

class TimeSlotWidget extends StatelessWidget {
  final TimeOfDay time;
  final List<Task> tasks;
  final Function(Task) onTaskTap;

  const TimeSlotWidget({
    super.key,
    required this.time,
    required this.tasks,
    required this.onTaskTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 80,
            child: Text(
              time.format(context),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Column(
              children: tasks
                  .map((task) => TaskTile(
                        task: task,
                        onTap: () => onTaskTap(task),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
