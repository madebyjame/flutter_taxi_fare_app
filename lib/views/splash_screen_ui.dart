// ignore_for_file: sort_child_properties_last

import 'package:flutter_taxi_fare_app/views/taxi_fare_ui.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    // หน่วงเวลา 3 วินาที แล้วเปิดหน้า TaxiFareUi แบบย้อนกลับไม่ได้
    Future.delayed(
      Duration(seconds: 3),
      () {
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => TaxiFareUi()),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Spacer(),
            // รูปแท็กซี่
            Image.asset(
              'assets/images/taxi.png',
              width: MediaQuery.of(context).size.width * 0.5,
            ),
            SizedBox(height: 30),
            // ชื่อแอป
            Text(
              'Taxi Fare Calculator',
              style: TextStyle(
                color: Colors.blue[300],
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'คำนวณค่าโดยสารแท็กซี่',
              style: TextStyle(
                color: Colors.blue[300],
                fontSize: 18,
              ),
            ),
            SizedBox(height: 30),
            // ตัวหมุนโหลด
            CircularProgressIndicator(
              color: Colors.amber,
            ),
            Spacer(),
            // รูปผู้พัฒนา
            CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage('assets/images/profile.png'),
            ),
            SizedBox(height: 10),
            // รหัสและชื่อผู้พัฒนา
            Text(
              'พัฒนาโดย',
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 14,
              ),
            ),
            Text(
              '6952d10010 นาย ศักดิ์ดา หวังสุข',
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 14,
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
