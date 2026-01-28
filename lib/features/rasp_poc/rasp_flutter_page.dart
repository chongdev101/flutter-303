import 'package:flutter/material.dart';

class RASPFlutterPage extends StatelessWidget {
  const RASPFlutterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RASP POC'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'RASP Proof of Concept',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'หน้านี้ใช้สำหรับทดสอบระบบ Runtime Application '
              'Self-Protection (RASP)\n\n'
              'เมื่อมีการตรวจพบความเสี่ยง เช่น\n'
              '- USB Debugging\n'
              '- Emulator / Simulator\n'
              '- App Tampering\n'
              '- Hook Framework (Frida / Magisk)\n\n'
              'ระบบจะทำการ Block การใช้งานโดยอัตโนมัติ',
            ),
          ],
        ),
      ),
    );
  }
}
