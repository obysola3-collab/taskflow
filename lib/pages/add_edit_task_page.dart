import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'database_view_page.dart';
import 'database_view_page.dart';

import '../database/database_helper.dart';
import '../models/task.dart';

class AddEditTaskPage extends StatefulWidget {
  final Task? task;

  const AddEditTaskPage({
    super.key,
    this.task,
  });

  @override
  State<AddEditTaskPage> createState() => _AddEditTaskPageState();
}

class _AddEditTaskPageState extends State<AddEditTaskPage> {
final _formKey = GlobalKey<FormState>();

final _titleController = TextEditingController();
final _descriptionController = TextEditingController();

DateTime selectedDate = DateTime.now();

bool isCompleted = false;

@override
void initState() {
super.initState();

if (widget.task != null) {
_titleController.text = widget.task!.title;
_descriptionController.text = widget.task!.description;
selectedDate = DateFormat(
'dd MMMM yyyy',
).parse(widget.task!.date);
isCompleted = widget.task!.isCompleted;
}
}

Future<void> pickDate() async {
final picked = await showDatePicker(
context: context,
initialDate: selectedDate,
firstDate: DateTime(2024),
lastDate: DateTime(2035),
);

if (picked != null) {
setState(() {
selectedDate = picked;
});
}
}

Future<void> saveTask() async {
if (!_formKey.currentState!.validate()) {
return;
}

final task = Task(
id: widget.task?.id,
title: _titleController.text,
description: _descriptionController.text,
date: DateFormat(
'dd MMMM yyyy',
).format(selectedDate),
isCompleted: isCompleted,
);

if (widget.task == null) {
await DatabaseHelper.instance.insertTask(task);
} else {
await DatabaseHelper.instance.updateTask(task);
}

if (mounted) {
Navigator.pop(context);
}
}

@override
Widget build(BuildContext context) {
return Scaffold(
  appBar: AppBar(
    centerTitle: true,
    elevation: 0,
    title: Text(
      widget.task == null
          ? "Tambah Tugas"
          : "Edit Tugas",
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),

body: Padding(
padding: const EdgeInsets.all(16),

child: Form(
key: _formKey,

child: ListView(
children: [
  TextFormField(
    controller: _titleController,
    decoration: const InputDecoration(
      labelText: "Judul Tugas",
      hintText: "Masukkan judul tugas",
      prefixIcon: Icon(Icons.title),
      border: OutlineInputBorder(),
    ),
    validator: (value) {
      if (value == null || value.trim().isEmpty) {
        return "Judul tugas tidak boleh kosong";
      }
      return null;
    },
  ),

  const SizedBox(height: 16),

  TextFormField(
    controller: _descriptionController,
    maxLines: 4,
    textInputAction: TextInputAction.done,
    decoration: const InputDecoration(
      labelText: "Deskripsi",
      hintText: "Masukkan deskripsi tugas",
      prefixIcon: Icon(Icons.description_outlined),
      alignLabelWithHint: true,
      border: OutlineInputBorder(),
    ),
  ),

  const SizedBox(height: 16),

  Container(
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: const Color(0xFFD8E4D7)),
      borderRadius: BorderRadius.circular(12),
    ),
    child: ListTile(
      leading: const Icon(
        Icons.calendar_month,
        color: Color(0xFF7A9E7E),
      ),
      title: const Text(
        "Tanggal",
        style: TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        DateFormat('dd MMMM yyyy').format(selectedDate),
      ),
      trailing: const Icon(Icons.arrow_drop_down),
      onTap: pickDate,
    ),
  ),

  const SizedBox(height: 16),

  DropdownButtonFormField<bool>(
    value: isCompleted,
    decoration: const InputDecoration(
      labelText: "Status",
      hintText: "Pilih status tugas",
      prefixIcon: Icon(Icons.flag_outlined),
      border: OutlineInputBorder(),
    ),
    items: const [
      DropdownMenuItem(
        value: false,
        child: Text("🟠 Belum Selesai"),
      ),
      DropdownMenuItem(
        value: true,
        child: Text("🟢 Selesai"),
      ),
    ],
    onChanged: (value) {
      setState(() {
        isCompleted = value!;
      });
    },
  ),

  const SizedBox(height: 30),

  SizedBox(
    width: double.infinity,
    height: 55,
    child: ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF7A9E7E),
        foregroundColor: Colors.white,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      onPressed: () async {
        await saveTask();
      },
      icon: const Icon(Icons.save),
      label: const Text(
        "Simpan",
        style: TextStyle(fontSize: 16),
      ),
    ),
  ),
],
),
),
),
);
}

@override
void dispose() {
  _titleController.dispose();
  _descriptionController.dispose();
  super.dispose();
}
}