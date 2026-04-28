import 'package:flutter/material.dart';
import 'package:baitap1/models/task.dart';
import 'package:baitap1/utils/date_formatter.dart';
import 'package:baitap1/utils/constants.dart';

class TaskCard extends StatefulWidget {
  final Task task;
  final Function(bool) onStatusChanged;
  final VoidCallback onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onStatusChanged,
    required this.onDelete,
  });

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  late bool _isDone;

  @override
  void initState() {
    super.initState();
    _isDone = widget.task.isDone;
  }

  @override
  void didUpdateWidget(TaskCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.task.isDone != widget.task.isDone) {
      _isDone = widget.task.isDone;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(widget.task.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => widget.onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
        child: ListTile(
          leading: Checkbox(
            value: _isDone,
            onChanged: (bool? newValue) async {
              if (newValue != null) {
                setState(() => _isDone = newValue);
                await widget.onStatusChanged(newValue);
              }
            },
          ),
          title: Text(
            widget.task.title,
            style: TextStyle(
              decoration: _isDone ? TextDecoration.lineThrough : null,
              color: _isDone ? Colors.grey : Colors.black,
            ),
          ),
          subtitle: Text(
            '${AppConstants.createdLabel}${formatDate(widget.task.createdAt)}',
            style: const TextStyle(fontSize: 12),
          ),
          trailing: PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: const Text(AppConstants.deleteButtonLabel),
                onTap: () => Future.delayed(
                  const Duration(milliseconds: 100),
                  widget.onDelete,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
