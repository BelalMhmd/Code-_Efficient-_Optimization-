import 'package:flutter/material.dart';
import 'optimize.dart';

class ParentPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Parent Page"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => Myproject()),
            );
          },
          style: ElevatedButton.styleFrom(
            padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          child: const Text("Open Projects Page"),
        ),
      ),
    );
  }
}

class Project {
  String name;
  String desc;
  DateTime date;

  Project(this.name, this.desc, this.date);
}

class Myproject extends StatefulWidget {
  @override
  State<Myproject> createState() => _HomePageState();
}

class _HomePageState extends State<Myproject> {
  List<Project> projects = [];

  bool showForm = false;

  TextEditingController nameController = TextEditingController();
  TextEditingController descController = TextEditingController();

  String formatDate(DateTime date) {
    final diff = DateTime.now().difference(date).inDays;

    if (diff == 0) return "Today";
    if (diff == 1) return "1 day ago";

    return "$diff days ago";
  }

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          Theme.of(context).scaffoldBackgroundColor,

      body: SingleChildScrollView(
        child: Column(
          children: [

            
            Container(
              padding: const EdgeInsets.only(
                top: 50,
                left: 16,
                right: 16,
                bottom: 20,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Row(
                children: [

                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xff0A2F63),
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.code,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Text(
                    "My Projects",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context)
                          .textTheme
                          .bodyLarge!
                          .color,
                    ),
                  ),

                  const Spacer(),

                  CircleAvatar(
                    backgroundColor:
                        const Color(0xff0A2F63)
                            .withOpacity(0.2),
                    child: const Icon(
                      Icons.person,
                      color: Color(0xff0A2F63),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    showForm = !showForm;
                  });
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF1E1E1E)
                        : Colors.grey.shade300,
                    borderRadius:
                        BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      "+ New Project",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .color,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

           
            if (showForm)
              AnimatedContainer(
                duration:
                    const Duration(milliseconds: 400),
                margin:
                    const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E1E1E)
                      : const Color(0xff263238),
                  borderRadius:
                      BorderRadius.circular(20),
                ),
                child: Column(
                  children: [

                    Text(
                      "Create New Project",
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: nameController,
                      style: TextStyle(
                        color: isDark
                            ? Colors.white
                            : Colors.black,
                      ),
                      decoration: InputDecoration(
                        hintText: "Project Name",
                        hintStyle: TextStyle(
                          color: isDark
                              ? Colors.white54
                              : Colors.grey,
                        ),
                        filled: true,
                        fillColor: isDark
                            ? const Color(0xFF2A2A2A)
                            : Colors.white,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: descController,
                      style: TextStyle(
                        color: isDark
                            ? Colors.white
                            : Colors.black,
                      ),
                      decoration: InputDecoration(
                        hintText: "Description",
                        hintStyle: TextStyle(
                          color: isDark
                              ? Colors.white54
                              : Colors.grey,
                        ),
                        filled: true,
                        fillColor: isDark
                            ? const Color(0xFF2A2A2A)
                            : Colors.white,
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    GestureDetector(
                      onTap: () {
                        if (nameController
                                .text
                                .trim()
                                .isEmpty ||
                            descController
                                .text
                                .trim()
                                .isEmpty) {
                          return;
                        }

                        setState(() {
                          projects.insert(
                            0,
                            Project(
                              nameController.text.trim(),
                              descController.text.trim(),
                              DateTime.now(),
                            ),
                          );

                          nameController.clear();
                          descController.clear();

                          showForm = false;
                        });
                      },
                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(15),

                          // نفس الألوان حتى في الدارك
                          gradient: const LinearGradient(
                            colors: [
                              Colors.blue,
                              Colors.purple,
                              Colors.pink,
                            ],
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            "Create Project",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 20),

            // PROJECTS
            ListView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              itemCount: projects.length,

              itemBuilder: (context, index) {
                final p = projects[index];

                return Dismissible(
                  key: ValueKey(
                    "${p.name}$index",
                  ),

                  direction:
                      DismissDirection.endToStart,

                  background: Container(
                    margin:
                        const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    alignment:
                        Alignment.centerRight,
                    padding:
                        const EdgeInsets.only(
                      right: 20,
                    ),
                    child: const Icon(
                      Icons.delete,
                      color: Colors.white,
                    ),
                  ),

                  confirmDismiss:
                      (direction) async {
                    return await showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text(
                          "Delete Project",
                        ),
                        content: const Text(
                          "Are you sure?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(
                                  context,
                                  false);
                            },
                            child: const Text("No"),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(
                                  context,
                                  true);
                            },
                            child:
                                const Text("Yes"),
                          ),
                        ],
                      ),
                    );
                  },

                  onDismissed: (_) {
                    final removedProject =
                        projects[index];

                    setState(() {
                      projects.remove(
                          removedProject);
                    });
                  },

                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              CodeAnalyzerPage(),
                        ),
                      );
                    },

                    child: Container(
                      margin:
                          const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      padding:
                          const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(
                                20),

                        // نفس الألوان في الدارك
                        gradient:
                            const LinearGradient(
                          colors: [
                            Colors.blue,
                            Colors.purple,
                            Colors.pink,
                          ],
                        ),

                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                          ),
                        ],
                      ),

                      child: Row(
                        children: [

                          const Icon(
                            Icons.code,
                            color: Colors.white,
                            size: 40,
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [

                                Text(
                                  p.name,
                                  style:
                                      const TextStyle(
                                    color:
                                        Colors.white,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(
                                    height: 5),

                                Text(
                                  p.desc,
                                  style:
                                      const TextStyle(
                                    color: Colors
                                        .white70,
                                  ),
                                ),

                                const SizedBox(
                                    height: 5),

                                Text(
                                  formatDate(
                                      p.date),
                                  style:
                                      const TextStyle(
                                    color: Colors
                                        .white60,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}