import 'package:flutter/material.dart';

class DoubtScreen extends StatelessWidget {
  const DoubtScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController doubtController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        title: const Text(
          "Ask a Doubt",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Doubt Input Field
            TextField(
              controller: doubtController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Type your doubt here...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (doubtController.text.isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Doubt submitted successfully!"),
                      ),
                    );
                    doubtController.clear();
                  }
                },
                child: const Text("Submit Doubt"),
              ),
            ),

            const SizedBox(height: 30),

            /// Dummy Doubts List
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Previous Doubts",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: const [
                  ListTile(
                    leading: Icon(Icons.help_outline),
                    title: Text("What is Flutter state management?"),
                  ),
                  ListTile(
                    leading: Icon(Icons.help_outline),
                    title: Text("Explain async and await in Dart."),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
