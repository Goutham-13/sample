import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo List',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? timer;

  int seconds = 1500;

  final List<Map<String, dynamic>> tasks = [
    {
      'title': 'Learn Flutter',
      'completed': false,
    },
    {
      'title': 'Build UI',
      'completed': true,
    },
  ];

  final TextEditingController controller = TextEditingController();

  /// START TIMER
  void startTimer() {
    timer?.cancel();

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (seconds > 0) {
          setState(() {
            seconds--;
          });
        } else {
          timer.cancel();
        }
      },
    );
  }

  /// RESET TIMER
  void resetTimer() {
    timer?.cancel();

    setState(() {
      seconds = 1500;
    });
  }

  /// FORMAT TIME
  String formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int remainingSeconds = totalSeconds % 60;

    String secondsText =
        remainingSeconds.toString().padLeft(2, '0');

    return "$minutes:$secondsText";
  }

  /// ADD TASK
  void addTask() {
    if (controller.text.trim().isEmpty) return;

    setState(() {
      tasks.add({
        'title': controller.text.trim(),
        'completed': false,
      });
    });

    controller.clear();
  }

  /// REMOVE TASK
  void removeTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  /// TOGGLE TASK
  void toggleTask(int index) {
    setState(() {
      tasks[index]['completed'] =
          !tasks[index]['completed'];
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor:
          const Color.fromARGB(255, 28, 18, 44),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "Todo List",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
        child: Column(
          children: [
            /// TIMER CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),

                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF7C3AED),
                    Color(0xFFB794F4),
                  ],
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),

              child: Column(
                children: [
                  const Text(
                    "Focus Timer",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    formatTime(seconds),
                    style: const TextStyle(
                      fontSize: 58,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children: [
                      ElevatedButton.icon(
                        onPressed: startTimer,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor:
                              Colors.deepPurple,
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                              16,
                            ),
                          ),
                        ),

                        icon: const Icon(Icons.play_arrow),

                        label: const Text(
                          "Start",
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 16),

                      ElevatedButton.icon(
                        onPressed: resetTimer,

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.white12,

                          foregroundColor: Colors.white,

                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                              16,
                            ),
                          ),
                        ),

                        icon: const Icon(Icons.refresh),

                        label: const Text(
                          "Reset",
                          style: TextStyle(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// INPUT FIELD
            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 18,
              ),

              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius:
                    BorderRadius.circular(20),
              ),

              child: TextField(
                controller: controller,

                style: const TextStyle(
                  fontSize: 16,
                ),

                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Enter a task",
                  hintStyle: TextStyle(
                    color: Colors.white54,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),

            /// ADD BUTTON
            SizedBox(
              width: double.infinity,
              height: 58,

              child: ElevatedButton(
                onPressed: addTask,

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xFF8B5CF6),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  elevation: 10,
                ),

                child: const Text(
                  "Add Task",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// TASK LI
            ListView.builder(
              shrinkWrap: true,

                  physics:
                      const NeverScrollableScrollPhysics(),
                itemCount: tasks.length,

                itemBuilder: (context, index) {
                  final task = tasks[index];

                  return Container(
                    margin:
                        const EdgeInsets.only(
                      bottom: 16,
                    ),

                    padding:
                        const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(
                        0.08,
                      ),

                      borderRadius:
                          BorderRadius.circular(
                        24,
                      ),

                      border: Border.all(
                        color:
                            Colors.white12,
                      ),
                    ),

                    child: Row(
                      children: [
                        /// CHECK BUTTON
                        GestureDetector(
                          onTap: () =>
                              toggleTask(index),

                          child: AnimatedContainer(
                            duration:
                                const Duration(
                              milliseconds: 300,
                            ),

                            height: 30,
                            width: 30,

                            decoration:
                                BoxDecoration(
                              shape:
                                  BoxShape.circle,

                              color: task[
                                      'completed']
                                  ? Colors.green
                                  : Colors
                                      .transparent,

                              border: Border.all(
                                color:
                                    Colors.white54,
                                width: 2,
                              ),
                            ),

                            child: task[
                                    'completed']
                                ? const Icon(
                                    Icons.check,
                                    size: 18,
                                    color:
                                        Colors.white,
                                  )
                                : null,
                          ),
                        ),

                        const SizedBox(width: 16),

                        /// TASK TITLE
                        Expanded(
                          child: Text(
                            task['title'],

                            style: TextStyle(
                              fontSize: 18,
                              fontWeight:
                                  FontWeight.w500,

                              decoration: task[
                                      'completed']
                                  ? TextDecoration
                                      .lineThrough
                                  : null,

                              color: task[
                                      'completed']
                                  ? Colors.white54
                                  : Colors.white,
                            ),
                          ),
                        ),

                        /// DELETE BUTTON
                        IconButton(
                          onPressed: () =>
                              removeTask(index),

                          icon: const Icon(
                            Icons.delete_rounded,
                            color:
                                Colors.redAccent,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    ),),);
  }
}