import 'package:flutter/material.dart';
import '../../models/repair_models.dart';

class TrackerScreen extends StatelessWidget {
  final List<RepairTask> tasks;
  final ValueChanged<String> onToggleTask;
  final ValueChanged<String> onDeleteTask;

  const TrackerScreen({
    super.key,
    required this.tasks,
    required this.onToggleTask,
    required this.onDeleteTask,
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(
        child: Text('No repair tasks yet. Add one from a guide or the + button.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: CheckboxListTile(
            value: task.isCompleted,
            onChanged: (_) => onToggleTask(task.id),
            title: Text(
              task.title,
              style: TextStyle(
                decoration:
                    task.isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            subtitle: Text(task.category),
            secondary: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => onDeleteTask(task.id),
              tooltip: 'Remove task',
            ),
          ),
        );
      },
    );
  }
}
