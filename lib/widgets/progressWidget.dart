import 'dart:math';

import 'package:flutter/material.dart';

class DeterminateCircularProgress extends StatelessWidget {
  const DeterminateCircularProgress({super.key});

  @override
  Widget build(BuildContext context) {
    double doubleInRange(Random source, num start, num end) {
      return source.nextDouble() * (end - start) + start;
    }

    var randNo = Random();
    double min = 0.01;
    double max = 1.0;
    double rand = doubleInRange(randNo, min, max);

    double progress = rand; // needs to integrate in the iot device

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 10,
                  backgroundColor: Color(0xFFE0E0E0),
                  valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xFF1D7CE4)), // Primary blue
                ),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D2D2E), // Text color
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            'Trash Capacity',
            style: TextStyle(fontSize: 18, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
