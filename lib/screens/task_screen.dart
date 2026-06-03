import 'package:flutter/material.dart';
import '../data/task_data.dart';
import '../services/storage_service.dart';
import 'home_screen.dart';
import 'notification_screen.dart';
import 'task_detail_screen.dart';
import 'add_task_screen.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  int currentIndex = 1;
  final TextEditingController searchController = TextEditingController();
  String selectedFilter = "Semua";

  
  void _handleAddTask(Map<String, dynamic> task) async {
   
    bool isDuplicate = tasks.any((t) => t["title"] == task["title"] && t["deadline"] == task["deadline"]);
    
    if (!isDuplicate) {
      tasks.add(task);
      await StorageService.saveTasks(tasks);
      setState(() {});
    }
  }

  String getRemainingTime(String deadline) {
    try {
      List<String> parts = deadline.split("/");
      DateTime dueDate = DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );

      // ignore: core_current_time_check
      Duration diff = dueDate.difference(DateTime.now());

      if (diff.inDays < 0) {
        return "Terlambat";
      }
      if (diff.inDays == 0) {
        return "Hari Ini";
      }
      return "Sisa ${diff.inDays} Hari";
    } catch (e) {
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. FILTER DATA
    List<Map<String, dynamic>> filteredTasks = tasks.where((task) {
      bool matchSearch = task["title"]
          .toString()
          .toLowerCase()
          .contains(searchController.text.toLowerCase());

      bool matchFilter = selectedFilter == "Semua"
          ? true
          : task["priority"] == selectedFilter;

      return matchSearch && matchFilter;
    }).toList();

    // 2. PROSES SORTING
    filteredTasks.sort((a, b) {
      if (a["priority"] == "Tinggi" && b["priority"] != "Tinggi") {
        return -1;
      }
      if (a["priority"] != "Tinggi" && b["priority"] == "Tinggi") {
        return 1;
      }
      return 0;
    });

    return Scaffold(
      backgroundColor: const Color(0xFFF7F3EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F3EF),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Tugas",
          style: TextStyle(
            color: Color(0xFF5A3E2B),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF8B5E3C),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddTaskScreen(
                onAddTask: _handleAddTask, 
              ),
            ),
          );
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: (_) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: "Cari tugas...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "${filteredTasks.length} Tugas",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                ChoiceChip(
                  label: const Text("Semua"),
                  selected: selectedFilter == "Semua",
                  onSelected: (_) {
                    setState(() {
                      selectedFilter = "Semua";
                    });
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text("Tinggi"),
                  selected: selectedFilter == "Tinggi",
                  onSelected: (_) {
                    setState(() {
                      selectedFilter = "Tinggi";
                    });
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text("Rendah"),
                  selected: selectedFilter == "Rendah",
                  onSelected: (_) {
                    setState(() {
                      selectedFilter = "Rendah";
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 15),
            Expanded(
              child: filteredTasks.isEmpty
                  ? Center(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 40,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/images/task_empty.png',
                              width: 256,
                              height: 256,
                              fit: BoxFit.cover,
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              "Belum ada daftar tugas",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "Tugas yang kamu tambahkan\nakan muncul di sini",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 25),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF8B5E3C),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => AddTaskScreen(
                                      onAddTask: _handleAddTask, 
                                    ),
                                  ),
                                );
                              },
                              child: const Text(
                                "Tambah Tugas",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredTasks.length,
                      itemBuilder: (context, index) {
                        final Map<String, dynamic> task = filteredTasks[index];

                        return Dismissible(
                          key: Key("${task["title"]}$index"),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(Icons.delete, color: Colors.white),
                          ),
                          onDismissed: (_) async {
                            setState(() {
                              tasks.remove(task);
                            });
                            await StorageService.saveTasks(tasks);
                          },
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => TaskDetailScreen(task: task),
                                ),
                              ).then((_) {
                                setState(() {});
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 15),
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 6,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 12,
                                    height: 70,
                                    decoration: BoxDecoration(
                                      color: task["priority"] == "Tinggi"
                                          ? Colors.red
                                          : Colors.green,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          task["title"] ?? "",
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          "📅 ${task["deadline"]}",
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          getRemainingTime(task["deadline"] ?? ""),
                                          style: TextStyle(
                                            color: getRemainingTime(task["deadline"] ?? "") == "Terlambat"
                                                ? Colors.red
                                                : Colors.orange,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: task["priority"] == "Tinggi"
                                                ? Colors.red.shade100
                                                : Colors.green.shade100,
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            "Prioritas ${task["priority"]}",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: task["priority"] == "Tinggi"
                                                  ? Colors.red
                                                  : Colors.green,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: Colors.grey,
                                    size: 18,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xFF8B5E3C),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomeScreen()),
            );
          }
          if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const NotificationScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: "Tugas"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notifikasi"),
        ],
      ),
    );
  }
}