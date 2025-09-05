import 'package:flutter/material.dart';

void main() => runApp(BMICalculatorApp());

class BMICalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BMICalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BMICalculatorScreen extends StatefulWidget {
  @override
  _BMICalculatorScreenState createState() => _BMICalculatorScreenState();
}

class _BMICalculatorScreenState extends State<BMICalculatorScreen> {
  double height = 150;
  int weight = 60;
  int age = 26;
  double bmi = 0;

  void calculateBMI() {
    setState(() {
      bmi = weight / ((height / 100) * (height / 100));
    });
  }

  void reset() {
    setState(() {
      bmi = 0;
      height = 150;
      weight = 60;
      age = 26;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1D1F33),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'BMI Calculator',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GenderCard(label: 'Male'),
                SizedBox(width: 20),
                GenderCard(label: 'Female'),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'Height: ${height.toStringAsFixed(1)} cm',
              style: TextStyle(color: Colors.white),
            ),
            Slider(
              value: height,
              min: 100,
              max: 220,
              onChanged: (value) {
                setState(() {
                  height = value;
                });
              },
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                WeightAgeCard(label: 'Weight', value: weight, onIncrement: () => setState(() => weight++), onDecrement: () => setState(() => weight--)),
                SizedBox(width: 20),
                WeightAgeCard(label: 'Age', value: age, onIncrement: () => setState(() => age++), onDecrement: () => setState(() => age--)),
              ],
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: calculateBMI,
              child: Text('Calculate'),
              style: ElevatedButton.styleFrom(
                primary: Color(0xFFEB1555),
                padding: EdgeInsets.symmetric(horizontal: 80, vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            SizedBox(height: 40),
            bmi > 0
                ? BMIResultScreen(bmi: bmi, onRecalculate: reset)
                : Container(),
          ],
        ),
      ),
    );
  }
}

class GenderCard extends StatelessWidget {
  final String label;
  const GenderCard({required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Color(0xFF111328),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
    );
  }
}

class WeightAgeCard extends StatelessWidget {
  final String label;
  final int value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const WeightAgeCard({required this.label, required this.value, required this.onIncrement, required this.onDecrement});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: Color(0xFF111328),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              '$value',
              style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(onPressed: onDecrement, icon: Icon(Icons.remove, color: Colors.white)),
                IconButton(onPressed: onIncrement, icon: Icon(Icons.add, color: Colors.white)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BMIResultScreen extends StatelessWidget {
  final double bmi;
  final VoidCallback onRecalculate;

  const BMIResultScreen({required this.bmi, required this.onRecalculate});

  @override
  Widget build(BuildContext context) {
    String resultText = bmi < 18.5
        ? 'Underweight'
        : bmi < 24.9
        ? 'Normal'
        : bmi < 29.9
        ? 'Overweight'
        : 'Obese';

    return Column(
      children: [
        Text(
          'Your Result',
          style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        Text(
          bmi.toStringAsFixed(1),
          style: TextStyle(color: Colors.white, fontSize: 50, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        Text(
          resultText,
          style: TextStyle(color: Colors.green, fontSize: 30),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: onRecalculate,
          child: Text('Re-Calculate'),
          style: ElevatedButton.styleFrom(
            primary: Color(0xFFEB1555),
            padding: EdgeInsets.symmetric(horizontal: 80, vertical: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ],
    );
  }
}
