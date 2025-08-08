import 'package:dio_lzz_fork_flutter/test_dio_request_cancellation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: TestHttpRequestCancellation());
  }
}
