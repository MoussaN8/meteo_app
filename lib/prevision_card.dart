import 'package:flutter/material.dart';

class PrevisionCard extends StatelessWidget {
  final String heure;
  final IconData icon;
  final String temperature;
  const PrevisionCard({
    super.key,
    required this.heure,
    required this.icon,
    required this.temperature,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: Card(
        elevation: 7,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(
                heure,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              SizedBox(height: 20),
              Icon(icon, size: 40.0),
              SizedBox(height: 20),
              Text(temperature),
            ],
          ),
        ),
      ),
    );
  }
}
