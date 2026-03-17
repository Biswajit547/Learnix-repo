import 'package:flutter/material.dart';

class DoubtScreen extends StatelessWidget {
  const DoubtScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text("Ask a Doubt"),
      ),
      body: const Center(
        child: Text("Doubt Screen Content Here"),
      ),
    );
  }
}
