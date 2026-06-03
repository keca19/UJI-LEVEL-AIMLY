import 'package:flutter/material.dart';
import '../data/task_data.dart';
import 'edit_task_screen.dart';
import '../services/storage_service.dart';

class TaskDetailScreen extends StatefulWidget {
  final Map<String, dynamic> task;

  const TaskDetailScreen({
    super.key,
    required this.task,
  });

  @override
  State<TaskDetailScreen> createState() =>
      _TaskDetailScreenState();
}

class _TaskDetailScreenState
    extends State<TaskDetailScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3EF),

    appBar: AppBar(
  backgroundColor: const Color(0xFFF7F3EF),
  elevation: 0,
  centerTitle: true,

  title: const Text(
    "Detail Tugas",
    style: TextStyle(
      color: Color(0xFF5A3E2B),
      fontWeight: FontWeight.bold,
    ),
  ),

  actions: [

    PopupMenuButton(

      onSelected: (value) {

        if (value == "edit") {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  EditTaskScreen(
                task: widget.task,
              ),
            ),
          ).then((_) {
            setState(() {});
          });

        }

        if (value == "hapus") {

          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(

                title: const Text(
                  "Hapus Tugas",
                ),

                content: const Text(
                  "Yakin ingin menghapus tugas ini?",
                ),

                actions: [

                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Batal",
                    ),
                  ),
                  
ElevatedButton(
  onPressed: () async {

    tasks.remove(widget.task);

    await StorageService.saveTasks(tasks);

    Navigator.pop(context);
    Navigator.pop(context);

  },

  child: const Text(
    "Hapus",
  ),
),
                  

                ],
              );
            },
          
);
        }

      },

      itemBuilder: (context) => [

        const PopupMenuItem(
          value: "edit",
          child: Text("Edit"),
        ),

        const PopupMenuItem(
          value: "hapus",
          child: Text("Hapus"),
        ),

      ],
    ),

  ],
),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Container(
              width: double.infinity,

              padding:
                  const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(20),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    widget.task["title"],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [

                      const Icon(
                        Icons.calendar_month,
                        color:
                            Color(0xFF8B5E3C),
                      ),

                      const SizedBox(width: 10),

                      Text(
                        "Deadline: ${widget.task["deadline"]}",
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),

                    ],
                  ),

                  const SizedBox(height: 18),

                  Row(
                    children: [

                      const Icon(
                        Icons.flag,
                        color:
                            Color(0xFF8B5E3C),
                      ),

                      const SizedBox(width: 10),

                      Text(
                        "Prioritas: ${widget.task["priority"]}",
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),

                    ],
                  ),

                ],
              ),
            ),

            const Spacer(),

SizedBox(
  width: double.infinity,

  child: ElevatedButton(

    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.green,
      padding: const EdgeInsets.symmetric(
        vertical: 18,
      ),
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(16),
      ),
    ),

    onPressed: () {

      showDialog(
        context: context,

        builder: (context) {
          return AlertDialog(

            title: const Text(
              "Selesaikan Tugas",
            ),

            content: const Text(
              "Tandai tugas ini sebagai selesai?",
            ),

            actions: [

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "Batal",
                ),
              ),

             ElevatedButton(
  onPressed: () async {

    completedTasks.add(widget.task);

    tasks.remove(widget.task);

    await StorageService.saveTasks(tasks);

    await StorageService.saveCompletedTasks(
      completedTasks,
    );

    Navigator.pop(context);
    Navigator.pop(context);

  },
  child: const Text(
    "Selesaikan",
  ),
),
            ],
          );
        },
      );

    },

    child: const Text(
      "Selesaikan Tugas",
      style: TextStyle(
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