import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Container(
        padding: EdgeInsets.all(20),
        color: Colors.grey[100],
        child: Column(
          children: [
            CustomCard(text: "OOP", color: Colors.blue[100]),
            CustomCard(text: "DART", color: Colors.blue[300]),
            CustomCard(
              text: "FLUTTER",
              gradientColors: [Colors.blue[300]!, Colors.blue[600]!],
            ),
          ],
        ),
      ),
    ),
  );
}

// CustomCard Widget
class CustomCard extends StatelessWidget {
  final String text;
  final Color? color;
  final List<Color>? gradientColors;

  const CustomCard({
    super.key,
    required this.text,
    this.color = Colors.blue,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: gradientColors == null ? color : null,
        gradient: gradientColors != null
            ? LinearGradient(colors: gradientColors!)
            : null,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(text, style: TextStyle(fontSize: 50, color: Colors.white)),
      ),
    );
  }
}
