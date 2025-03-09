import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_edit_dialog.dart';

class TaskList extends StatelessWidget {
  const TaskList({Key? key}) : super(key: key);

  Future<void> _showTaskDialog(BuildContext context, {String? taskId}) async {
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    final task = taskId != null
        ? taskProvider.tasks.firstWhere((task) => task.id == taskId)
        : null;

    final result = await showDialog(
      context: context,
      builder: (context) => TaskEditDialog(
        initialTitle: task?.title,
        initialDescription: task?.description,
        initialDueDate: task?.dueDate,
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      if (taskId != null) {
        await taskProvider.updateTask(
          taskId,
          title: result['title'],
          description: result['description'],
          dueDate: result['dueDate'],
        );
      } else {
        await taskProvider.addTask(
          result['title'],
          description: result['description'],
          dueDate: result['dueDate'],
        );
      }
    }
  }

  void _deleteTask(BuildContext context, String taskId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('删除任务'),
        content: const Text('确定要删除这个任务吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () async {
              await Provider.of<TaskProvider>(context, listen: false).deleteTask(taskId);
              Navigator.pop(context);
            },
            child: const Text('删除'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        final tasks = taskProvider.tasks;
        if (tasks.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('还没有任务，点击右下角的按钮添加新任务'),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 80.0),
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
              child: ListTile(
                leading: Checkbox(
                  value: task.isCompleted,
                  onChanged: (value) async {
                    await taskProvider.toggleTaskComplete(task.id);
                  },
                ),
                title: Text(
                  task.title,
                  style: TextStyle(
                    decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(task.description ?? ''),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _showTaskDialog(context, taskId: task.id),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _deleteTask(context, task.id),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
} 