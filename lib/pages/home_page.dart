/*
 * @Author: zhizhuo110
 * @Date: 2025-03-09 13:44:17
 * @LastEditors: zhizhuo110
 * @LastEditTime: 2025-03-09 15:50:54
 * @FilePath: /time_tracker/lib/pages/home_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import '../widgets/task_list.dart';
import '../widgets/task_edit_dialog.dart';
import 'statistics_page.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../providers/theme_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  Future<void> _showAddTaskDialog(BuildContext context) async {
    final result = await showDialog(
      context: context,
      builder: (context) => const TaskEditDialog(),
    );

    if (result != null && result is Map<String, dynamic>) {
      final taskProvider = Provider.of<TaskProvider>(context, listen: false);
      await taskProvider.addTask(
        result['title'],
        description: result['description'],
        dueDate: result['dueDate'],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('时间管理'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == 'statistics') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const StatisticsPage()),
                );
              } else if (value == 'theme') {
                themeProvider.toggleTheme();
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'statistics',
                child: Row(
                  children: [
                    Icon(Icons.insert_chart_outlined_rounded),
                    SizedBox(width: 8),
                    Text('统计'),
                  ],
                ),
              ),
              PopupMenuItem<String>(
                value: 'theme',
                child: Row(
                  children: [
                    Icon(themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode),
                    const SizedBox(width: 8),
                    Text(themeProvider.isDarkMode ? '浅色模式' : '深色模式'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: const [
          Expanded(
            child: TaskList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
} 