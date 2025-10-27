import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  final String title;
  final bool done;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const TaskTile({
    super.key,
    required this.title,
    required this.done,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(
          decoration: done ? TextDecoration.lineThrough : null,
          color: done ? Colors.grey : Colors.black,
        ),
      ),
      leading: Checkbox(
        value: done,
        onChanged: (_) => onTap(),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.redAccent),
        onPressed: onDelete,
      ),
    );
  }
}
