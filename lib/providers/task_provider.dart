import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  late Box<Task> _taskBox;
  List<Task> _tasks = [];
  bool _isInitialized = false;

  List<Task> get tasks => _tasks;

  List<Task> get completedTasks => _tasks.where((task) => task.isCompleted).toList();
  
  List<Task> get pendingTasks => _tasks.where((task) => !task.isCompleted).toList();

  TaskProvider() {
    _initHive();
  }

  Future<void> _initHive() async {
    try {
      _taskBox = await Hive.openBox<Task>('tasks');
      _tasks = _taskBox.values.toList();
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      // 如果打开数据库失败，尝试删除并重新创建
      await Hive.deleteBoxFromDisk('tasks');
      _taskBox = await Hive.openBox<Task>('tasks');
      _tasks = [];
      _isInitialized = true;
      notifyListeners();
    }
  }

  // 获取最近7天每天完成的任务数量
  List<int> getWeeklyCompletedTasks() {
    final now = DateTime.now();
    final List<int> weeklyData = List.filled(7, 0);
    
    for (var i = 0; i < 7; i++) {
      final day = now.subtract(Duration(days: 6 - i));
      final count = _tasks.where((task) => 
        task.isCompleted &&
        task.createdAt.year == day.year &&
        task.createdAt.month == day.month &&
        task.createdAt.day == day.day
      ).length;
      weeklyData[i] = count;
    }
    
    return weeklyData;
  }

  Future<void> addTask(String title, {String? description, DateTime? dueDate}) async {
    if (!_isInitialized) {
      await _initHive();
    }
    
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      dueDate: dueDate,
    );
    
    await _taskBox.add(task);
    _tasks = _taskBox.values.toList();
    notifyListeners();
  }

  Future<void> updateTask(String id, {String? title, String? description, DateTime? dueDate}) async {
    if (!_isInitialized) {
      await _initHive();
    }
    
    final taskIndex = _tasks.indexWhere((task) => task.id == id);
    if (taskIndex != -1) {
      final task = _tasks[taskIndex];
      if (title != null) task.title = title;
      if (description != null) task.description = description;
      task.dueDate = dueDate;
      await task.save();
      _tasks = _taskBox.values.toList();
      notifyListeners();
    }
  }

  Future<void> toggleTaskComplete(String id) async {
    if (!_isInitialized) {
      await _initHive();
    }
    
    final taskIndex = _tasks.indexWhere((task) => task.id == id);
    if (taskIndex != -1) {
      final task = _tasks[taskIndex];
      task.toggleComplete();
      _tasks = _taskBox.values.toList();
      notifyListeners();
    }
  }

  Future<void> deleteTask(String id) async {
    if (!_isInitialized) {
      await _initHive();
    }
    
    final task = _tasks.firstWhere((task) => task.id == id);
    await task.delete();
    _tasks = _taskBox.values.toList();
    notifyListeners();
  }
} 