import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/task.dart';
import '../widgets/task_card.dart';
import 'add_edit_task_page.dart';
import 'database_view_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  @override
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final DatabaseHelper dbHelper = DatabaseHelper.instance;

  List<Task> taskList = [];

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  Future<void> loadTasks() async {
    final data = await dbHelper.getTasks();
    // PERBAIKAN: Gunakan setState untuk memperbarui UI
    setState(() {
      taskList = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 85,

        title: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "🌿 TaskFlow",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              "Kelola tugas harian Anda",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.storage),
            tooltip: "Lihat Database",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const DatabaseViewPage(),
                ),
              );
            },
          ),
        ],
      ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: taskList.isEmpty
              ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Tugas Hari Ini",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF374151),
                ),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.task_alt,
                        size: 90,
                        color: Color(0xFF7A9E7E),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Belum ada tugas",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "Tekan tombol + untuk menambahkan tugas pertama Anda.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )
              : ListView.builder(
        itemCount: taskList.length,
        itemBuilder: (context, index) {
          return TaskCard(
            task: taskList[index],
            onEdit: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditTaskPage(
                    task: taskList[index],
                  ),
                ),
              );
              loadTasks();
            },
              onDelete: () async {
                final result = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Konfirmasi"),
                    content: const Text(
                      "Apakah Anda yakin ingin menghapus tugas ini?",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context, false);
                        },
                        child: const Text("Batal"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context, true);
                        },
                        child: const Text("Hapus"),
                      ),
                    ],
                  ),
                );

                if (result == true) {
                  await dbHelper.deleteTask(taskList[index].id!);

                  loadTasks();

                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Tugas berhasil dihapus"),
                      ),
                    );
                  }
                }
              },
          );
        },
      ),
        ),
      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddEditTaskPage(),
            ),
          );

          loadTasks();
        },

        backgroundColor: const Color(0xFF7A9E7E),
        foregroundColor: Colors.white,

        elevation: 6,

        icon: const Icon(
          Icons.add,
          size: 24,
        ),

        label: const Text(
          "Tambah",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

    );
  }
}