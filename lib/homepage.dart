import 'package:flutter/material.dart';
import 'package:project1/myproject.dart';
import 'package:project1/optimize.dart';
import 'package:project1/profilepage.dart';
import 'package:project1/settingpage.dart';

class HomePage extends StatefulWidget {
  final String userName;

  const HomePage({super.key, required this.userName});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: IndexedStack(
        index: currentIndex,
        children: [
          _homeContent(),
          CodeAnalyzerPage(),
          Myproject(),
          SettingsPage(),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: const Color(0xff0A2F63),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.speed), label: "Optimize"),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: "Projects"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Setting"),
        ],
      ),
    );
  }

  Widget _homeContent() {
    String today =
        "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}";

    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hello ${widget.userName}!",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context)
                            .textTheme
                            .bodyLarge!
                            .color,
                      ),
                    ),
                    Text(
                      today,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfilePage(
                          email: 'ahmed12@gmail.com',
                        ),
                      ),
                    );
                  },
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: isDark
                        ? Colors.grey.shade800
                        : const Color(0xff0A2F63),
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            const Text(
              "Quick Action",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xff0A2F63),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () => setState(() => currentIndex = 1),
                  child: _card(Icons.play_arrow_outlined, "Optimize your\ncode"),
                ),
                GestureDetector(
                  onTap: () => setState(() => currentIndex = 2),
                  child: _card(Icons.folder, "My Projects"),
                ),
              ],
            ),

            const SizedBox(height: 40),

            const Text(
              "Recent Activity",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xff0A2F63),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(IconData icon, String text) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 140,
      height: 110,
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade800 : const Color(0xff0A2F63),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: const Color(0xffCE369F), size: 40),
          const SizedBox(height: 8),
          Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          )
        ],
      ),
    );
  }
}