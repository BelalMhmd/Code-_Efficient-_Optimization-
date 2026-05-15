import 'package:flutter/material.dart';
import 'package:project1/resultpage.dart';

class CodeAnalyzerPage extends StatefulWidget {
  @override
  State<CodeAnalyzerPage> createState() => _CodeAnalyzerPageState();
}

class _CodeAnalyzerPageState extends State<CodeAnalyzerPage> {
  String selectedLanguage = 'Python';
  final TextEditingController _codeController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color inputBgColor = Color(0xFF1E2631);
    const Color hintTextColor = Color(0xFF9098A3);
    const Color logoBgColor = Color(0xFF03163A);

    const LinearGradient logoSymbolGradient = LinearGradient(
      colors: [Color(0xFFE520B3), Color(0xFF8C34E6)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    const LinearGradient buttonGradient = LinearGradient(
      colors: [Color(0xFF0D1B3E), Color(0xFFE520B3)],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Code Analyzer",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              "ai_mock_server.py",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 40),

              Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: logoBgColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: ShaderMask(
                      shaderCallback: (bounds) =>
                          logoSymbolGradient.createShader(
                        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                      ),
                      child: const Text(
                        "</>",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 50,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Ready to optimize your code",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Paste your code below and click Analyze",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 180),

              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: inputBgColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedLanguage,
                      dropdownColor: inputBgColor,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                        size: 18,
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Python',
                          child: Text('Python'),
                        ),
                        DropdownMenuItem(
                          value: 'JavaScript',
                          child: Text('JavaScript'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedLanguage = value!;
                        });
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Container(
                height: 150,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: inputBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _codeController,
                  maxLines: null,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: "Paste your code here for analysis...",
                    hintStyle: TextStyle(
                      color: hintTextColor,
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultPage(
                        code: _codeController.text,
                        language: selectedLanguage,
                      ),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    gradient: buttonGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      "Analyze Code",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}