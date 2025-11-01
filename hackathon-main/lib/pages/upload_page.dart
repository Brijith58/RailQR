import 'package:flutter/material.dart';
import '../api/api_service.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("File Upload")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            String path = "C:/Users/parvathraj/Desktop/sample.png"; // your file path
            await ApiService.uploadFile(path);
          },
          child: const Text("Upload File"),
        ),
      ),
    );
  }
}
