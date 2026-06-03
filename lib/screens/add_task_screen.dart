import 'package:flutter/material.dart';
import '../data/task_data.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart'; 

class AddTaskScreen extends StatefulWidget {
  final Function(Map<String, dynamic>) onAddTask;

  const AddTaskScreen({
    super.key,
    required this.onAddTask,
  });

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController titleController = TextEditingController();
  DateTime? selectedDate;
  String priority = "";

  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      final now = DateTime.now();

      final today = DateTime(
        now.year,
        now.month,
        now.day,
      );

      final deadline = DateTime(
        picked.year,
        picked.month,
        picked.day,
      );

      int difference = deadline.difference(today).inDays;

      setState(() {
        selectedDate = picked;
        priority = difference <= 1 ? "Tinggi" : "Rendah";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F3EF),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Tambah Tugas",
          style: TextStyle(
            color: Color(0xFF5A3E2B),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Judul Tugas",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Masukkan tugas...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              "Deadline",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: pickDate,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedDate == null
                          ? "Pilih tanggal"
                          : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                      style: TextStyle(
                        fontSize: 16,
                        color: selectedDate == null ? Colors.grey : Colors.black,
                      ),
                    ),
                    const Icon(Icons.calendar_month),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (priority.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: priority == "Tinggi" ? Colors.red.shade50 : Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: priority == "Tinggi" ? Colors.red : Colors.green,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.flag,
                      color: priority == "Tinggi" ? Colors.red : Colors.green,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "Prioritas $priority",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: priority == "Tinggi" ? Colors.red : Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B5E3C),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  if (titleController.text.isEmpty || selectedDate == null) {
                    return;
                  }

                  final String deadlineStr =
                      "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}";

                  final task = {
                    "title": titleController.text,
                    "deadline": deadlineStr,
                    "priority": priority,
                    "time": "00.00",
                  };

                  
                  if (priority == "Tinggi") {
                    Future.delayed(const Duration(seconds: 10), () async {
                      await NotificationService.showDeadlineNotification(
                        title: task["title"].toString(),
                        deadline: deadlineStr,
                      );
                    });
                  }

                  
                  widget.onAddTask(task);
                  
                  if (context.mounted) {
                    Navigator.pop(context);
                  }
                },
                child: const Text(
                  "Tambah Tugas",
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}