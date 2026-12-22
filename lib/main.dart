import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MenuPage(),
    );
  }
}

// หน้าเมนู
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Calculate1Page(),
                ),
              );
            },
            child: const Text("พื้นที่สามเหลี่ยม"),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Calculate2Page(),
                ),
              );
            },
            child: const Text("เซลเซียส เป็น เคลวิน"),
          ),
        ],
      ),
    );
  }
}

// หน้าคำนวณพื้นที่สามเหลี่ยม
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {

  // พื้นที่สามเหลี่ยม = 1/2 * ฐาน * สูง

  // logic การทำงาน
  final baseController = TextEditingController();
  final heightController = TextEditingController();

  double area = 0;
  double base = 0;
  double height = 0;

  void calculate() {
    base = double.tryParse(baseController.text) ?? 0;
    height = double.tryParse(heightController.text) ?? 0;

    setState(() {
      area = base * height * 0.5;
    });
  }

  // หน้าจอ
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำนวณพื้นที่สามเหลี่ยม'),
      ),
      body: Column(
        children: [
          Text("ฐาน $base เมตร สูง $height เมตร"),

          Text("พื้นที่เท่ากับ $area ตารางเมตร"),

          TextField(
            controller: baseController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              label: Text("ความยาวฐาน (เมตร)"),
              icon: Icon(Icons.horizontal_rule_rounded),
              iconColor: Colors.green,
            ),
          ),

          TextField(
            controller: heightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              label: Text("ความสูง (เมตร)"),
              icon: Icon(Icons.horizontal_rule_rounded),
              iconColor: Colors.green,
            ),
          ),

          ElevatedButton(
            onPressed: calculate,
            child: const Text('คำนวณ'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    baseController.dispose();
    heightController.dispose();
    super.dispose();
  }
}

// หน้าคำนวณอุณหภูมิ Celsius เป็น Kelvin
class Calculate2Page extends StatefulWidget {
  const Calculate2Page({super.key});

  @override
  State<Calculate2Page> createState() => _Calculate2PageState();
}

class _Calculate2PageState extends State<Calculate2Page> {

  // logic การทำงาน
  final celsiusController = TextEditingController();

  double celsius = 0;
  double kelvin = 0;

  void calculate() {
    celsius = double.tryParse(celsiusController.text) ?? 0;

    setState(() {
      if (celsius < -273.15) {
        kelvin = 0;
      } else {
        kelvin = celsius + 273.15;
      }
    });
  }

  // หน้าจอ
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำนวณอุณหภูมิ'),
      ),
      body: Column(
        children: [
          Text("อุณหภูมิ Celsius = $celsius °C"),

          Text("อุณหภูมิ Kelvin = ${kelvin.toStringAsFixed(2)} K"),

          TextField(
            controller: celsiusController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              label: Text("อุณหภูมิ Celsius (°C)"),
              icon: Icon(Icons.thermostat),
              iconColor: Colors.green,
            ),
          ),

          ElevatedButton(
            onPressed: calculate,
            child: const Text('คำนวณ'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    celsiusController.dispose();
    super.dispose();
  }
}
