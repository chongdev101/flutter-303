// lib/features/home/home_page.dart (Stateful version)
import 'package:flutter/material.dart';
import '../../core/security/rasp/rasp_threat_handler.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    // ensure any pending threat is displayed once first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      RaspThreatHandler.showPendingIfAny();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(child: Text('Home')),
    );
  }
}
