/*
 * @Author: zhizhuo110
 * @Date: 2025-03-09 11:32:55
 * @LastEditors: zhizhuo110
 * @LastEditTime: 2025-03-09 15:00:38
 * @FilePath: /time_tracker/lib/models/task_adapter.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:hive/hive.dart';
import 'task.dart';

class TaskAdapter extends TypeAdapter<Task> {
  @override
  final typeId = 0;

  @override
  Task read(BinaryReader reader) {
    final id = reader.readString();
    final title = reader.readString();
    final description = reader.readString();
    final isCompleted = reader.readBool();
    final totalTimeInMinutes = reader.readInt();
    final createdAtMillis = reader.readInt();
    final hasDueDate = reader.readBool();
    final dueDateMillis = hasDueDate ? reader.readInt() : null;
    
    return Task(
      id: id,
      title: title,
      description: description,
      isCompleted: isCompleted,
      totalTimeInMinutes: totalTimeInMinutes,
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAtMillis),
      dueDate: dueDateMillis != null ? DateTime.fromMillisecondsSinceEpoch(dueDateMillis) : null,
    );
  }

  @override
  void write(BinaryWriter writer, Task obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.title);
    writer.writeString(obj.description ?? '');
    writer.writeBool(obj.isCompleted);
    writer.writeInt(obj.totalTimeInMinutes);
    writer.writeInt(obj.createdAt.millisecondsSinceEpoch);
    writer.writeBool(obj.dueDate != null);
    if (obj.dueDate != null) {
      writer.writeInt(obj.dueDate!.millisecondsSinceEpoch);
    }
  }
} 