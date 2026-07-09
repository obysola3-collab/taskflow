import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Judul + Menu
            Row(
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF374151),
                    ),
                  ),
                ),

                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == "edit") {
                      onEdit();
                    } else {
                      onDelete();
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: "edit",
                      child: Text("Edit"),
                    ),
                    PopupMenuItem(
                      value: "delete",
                      child: Text("Hapus"),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 10),

            Text(
              task.description,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 18),

            Row(
              children: [

                const Icon(
                  Icons.calendar_today,
                  size: 18,
                  color: Color(0xFF7A9E7E),
                ),

                const SizedBox(width: 8),

                Text(
                  task.date,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: task.isCompleted
                    ? Colors.green.shade100
                    : Colors.orange.shade100,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [

                  Icon(
                    task.isCompleted
                        ? Icons.check_circle
                        : Icons.schedule,
                    size: 18,
                    color: task.isCompleted
                        ? Colors.green
                        : Colors.orange,
                  ),

                  const SizedBox(width: 8),

                  Text(
                    task.isCompleted
                        ? "Selesai"
                        : "Belum Selesai",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: task.isCompleted
                          ? Colors.green
                          : Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}