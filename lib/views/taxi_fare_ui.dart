// ignore_for_file: sort_child_properties_last

import 'package:material_ui/material_ui.dart';

class TaxiFareUi extends StatefulWidget {
  const TaxiFareUi({super.key});

  @override
  State<TaxiFareUi> createState() => _TaxiFareUiState();
}

class _TaxiFareUiState extends State<TaxiFareUi> {
  // ตัวควบคุมช่องกรอกข้อมูล
  TextEditingController distanceCtrl = TextEditingController();
  TextEditingController trafficCtrl = TextEditingController();

  // ตัวแปรเก็บค่าโดยสารที่แสดงบนหน้าจอ
  String fare = '0.00';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // แสดง appBar
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        title: Text(
          'Taxi Fare',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(35),
          child: Center(
            child: Column(
              children: [
                // รูปแท็กซี่
                Image.asset(
                  'assets/images/taxi.png',
                  width: MediaQuery.of(context).size.width * 0.5,
                ),
                SizedBox(height: 20),
                Text(
                  'คำนวณค่าโดยสารแท็กซี่',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                // ช่องระยะทาง
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'ระยะทาง (กิโลเมตร) 🛣️',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: distanceCtrl,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    hintText: 'กรุณากรอกระยะทาง',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                // ช่องเวลารถติด
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'เวลารถติด (นาที) ⏰',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: trafficCtrl,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    hintText: 'กรุณากรอกเวลารถติด',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 25),
                // ปุ่มคำนวณค่าโดยสาร
                ElevatedButton(
                  onPressed: () {
                    // validate ตรวจสอบว่ากรอกครบหรือไม่
                    if (distanceCtrl.text.isEmpty || trafficCtrl.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Row(
                            children: [
                              Icon(
                                Icons.warning,
                                color: Colors.amber,
                              ),
                              SizedBox(width: 15),
                              Text('กรุณากรอกข้อมูลให้ครบถ้วน'),
                            ],
                          ),
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 2),
                        ),
                      );
                      return;
                    }

                    // แปลงข้อความเป็นตัวเลข
                    double distance = double.parse(distanceCtrl.text);
                    double traffic = double.parse(trafficCtrl.text);

                    // คำนวณค่าโดยสารตามระยะทาง (คิดเป็นขั้นตามอัตรา)
                    // กม.แรก 35 บาท
                    // กม.ที่ 2-10 กม.ละ 6.50 บาท
                    // กม.ที่ 10-20 กม.ละ 7.00 บาท
                    // กม.ที่ 20-40 กม.ละ 8.00 บาท
                    // กม.ที่ 40-60 กม.ละ 8.50 บาท
                    // กม.ที่ 60-80 กม.ละ 9.00 บาท
                    // เกิน 80 กม.ขึ้นไป กม.ละ 10.50 บาท
                    double result = 0;
                    if (distance <= 1) {
                      result = 35;
                    } else if (distance <= 10) {
                      result = 35 + (distance - 1) * 6.50;
                    } else if (distance <= 20) {
                      result = 93.50 + (distance - 10) * 7.00;
                    } else if (distance <= 40) {
                      result = 163.50 + (distance - 20) * 8.00;
                    } else if (distance <= 60) {
                      result = 323.50 + (distance - 40) * 8.50;
                    } else if (distance <= 80) {
                      result = 493.50 + (distance - 60) * 9.00;
                    } else {
                      result = 673.50 + (distance - 80) * 10.50;
                    }

                    // บวกค่ารถติด นาทีละ 3 บาท
                    result = result + (traffic * 3.00);

                    // แสดงผลบนหน้าจอ
                    setState(() {
                      fare = result.toStringAsFixed(2);
                    });
                  },
                  child: Text(
                    'คำนวณค่าโดยสาร',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      50,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                // ปุ่มยกเลิก ล้างหน้าจอให้เหมือนตอนเปิดครั้งแรก
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      distanceCtrl.clear();
                      trafficCtrl.clear();
                      fare = '0.00';
                    });
                  },
                  child: Text(
                    'ยกเลิก',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      50,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 25),
                // กล่องแสดงค่าโดยสาร
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.amber[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'ค่าโดยสารแท็กซี่',
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        fare,
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'บาท',
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
