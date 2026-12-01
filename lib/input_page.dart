
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'reusable_card.dart';
import 'result_page.dart';

const Color activeCardColor = Color(0xFF1D1E33);
const Color inactiveCardColor = Color(0xFF111328);
const Color bottomButtonColor = Color(0xFFEB1555);

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  String selectedGender = '';
  int height = 170;
  int weight = 60;
  int age = 20;

  void calculate() {
    if (selectedGender.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng chọn giới tính')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          height: height,
          weight: weight,
        ),
      ),
    );
  }

  Widget buildGenderCard(String gender, IconData icon) {
    final bool isSelected = selectedGender == gender;

    return Expanded(
      child: ReusableCard(
        color: isSelected ? activeCardColor : inactiveCardColor,
        onPress: () {
          setState(() {
            selectedGender = gender;
          });
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              gender,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildNumberCard(
      String title,
      int value,
      VoidCallback decrease,
      VoidCallback increase,
      ) {
    return Expanded(
      child: ReusableCard(
        color: activeCardColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: const TextStyle(fontSize: 18)),
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton.small(
                  heroTag: '${title}_minus',
                  backgroundColor: const Color(0xFF4C4F5E),
                  onPressed: decrease,
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 10),
                FloatingActionButton.small(
                  heroTag: '${title}_plus',
                  backgroundColor: const Color(0xFF4C4F5E),
                  onPressed: increase,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI CALCULATOR'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0A0E21),
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                buildGenderCard('NAM', Icons.male),
                buildGenderCard('NỮ', Icons.female),
              ],
            ),
          ),

          Expanded(
            child: ReusableCard(
              color: activeCardColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'CHIỀU CAO',
                    style: TextStyle(fontSize: 18),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '$height',
                        style: const TextStyle(
                          fontSize: 50,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(' cm'),
                    ],
                  ),
                  Slider(
                    value: height.toDouble(),
                    min: 120,
                    max: 220,
                    activeColor: bottomButtonColor,
                    onChanged: (value) {
                      setState(() {
                        height = value.round();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Row(
              children: [
                buildNumberCard(
                  'CÂN NẶNG (kg)',
                  weight,
                      () => setState(() {
                    if (weight > 1) weight--;
                  }),
                      () => setState(() {
                    weight++;
                  }),
                ),
                buildNumberCard(
                  'TUỔI',
                  age,
                      () => setState(() {
                    if (age > 1) age--;
                  }),
                      () => setState(() {
                    age++;
                  }),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: calculate,
            child: Container(
              width: double.infinity,
              height: 65,
              color: bottomButtonColor,
              child: const Center(
                child: Text(
                  'TÍNH BMI',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
