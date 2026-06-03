import 'package:flutter/material.dart';

class EditTaskScreen extends StatefulWidget {
  final Map<String, dynamic> task;

  const EditTaskScreen({
    super.key,
    required this.task,
  });

  @override
  State<EditTaskScreen> createState() =>
      _EditTaskScreenState();
}

class _EditTaskScreenState
    extends State<EditTaskScreen> {
  late TextEditingController titleController;

  DateTime? selectedDate;
  String priority = "";

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(
      text: widget.task["title"],
    );

    List<String> parts =
        widget.task["deadline"].split("/");

    selectedDate = DateTime(
      int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
    );

    priority = widget.task["priority"];
  }

  Future<void> pickDate() async {
    DateTime? picked =
        await showDatePicker(
      context: context,
      initialDate:
          selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      int difference =
          picked
              .difference(DateTime.now())
              .inDays;

      setState(() {
        selectedDate = picked;

        priority =
            difference <= 1
                ? "Tinggi"
                : "Rendah";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFFF7F3EF),

      appBar: AppBar(
        backgroundColor:
            const Color(0xFFF7F3EF),
        title: const Text(
          "Edit Tugas",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: titleController,

              decoration:
                  const InputDecoration(
                labelText:
                    "Judul Tugas",
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            GestureDetector(
              onTap: pickDate,

              child: Container(
                width: double.infinity,

                padding:
                    const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.white,

                  border: Border.all(
                    color: Colors.grey,
                  ),

                  borderRadius:
                      BorderRadius.circular(
                          10),
                ),

                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,

                  children: [
                    Text(
                      selectedDate == null
                          ? "Pilih Deadline"
                          : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                    ),

                    const Icon(
                      Icons.calendar_month,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,

              padding:
                  const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: priority == "Tinggi"
                    ? Colors.red.shade100
                    : Colors.green.shade100,

                borderRadius:
                    BorderRadius.circular(
                        10),
              ),

              child: Text(
                "Prioritas $priority",

                style: TextStyle(
                  fontWeight:
                      FontWeight.bold,

                  color: priority ==
                          "Tinggi"
                      ? Colors.red
                      : Colors.green,
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {
                  widget.task["title"] =
                      titleController.text;

                  widget.task["deadline"] =
                      "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}";

                  widget.task["priority"] =
                      priority;

                  Navigator.pop(
                    context,
                    true,
                  );
                },

                child: const Text(
                  "Simpan",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}