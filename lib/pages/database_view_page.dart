import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/task.dart';

class DatabaseViewPage extends StatefulWidget {
  const DatabaseViewPage({super.key});

  @override
  State<DatabaseViewPage> createState() => _DatabaseViewPageState();
}

class _DatabaseViewPageState extends State<DatabaseViewPage> {
  List<Task> taskList = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await DatabaseHelper.instance.getTasks();

    setState(() {
      taskList = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [

          IconButton(

            icon: const Icon(Icons.storage),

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
        title: const Text("Database SQLite"),
      ),

      body: taskList.isEmpty
          ? const Center(
        child: Text("Database masih kosong"),
      )
          : ListView.builder(
        itemCount: taskList.length,
        itemBuilder: (context, index) {
          final task = taskList[index];

          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "ID : ${task.id}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text("Judul : ${task.title}"),

                  Text("Deskripsi : ${task.description}"),

                  Text("Tanggal : ${task.date}"),

                  Text(
                    "Status : ${task.isCompleted ? "Selesai" : "Belum Selesai"}",
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}