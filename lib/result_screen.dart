import 'package:flutter/material.dart';
import 'recommendations_screen.dart';

class ResultScreen extends StatelessWidget {
  final Map<String, dynamic> result;

  const ResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final prediction = result['prediction'] ?? 'Unknown';
    final confidence = result['confidence'] ?? '0%';
    final bmi = double.tryParse(result['bmi']?.toString() ?? '0') ?? 0.0;
    final isPCOS = prediction == 'PCOS Detected';

    final confidenceValue = double.tryParse(
          confidence.toString().replaceAll('%', ''),
        ) ??
        0.0;

    String bmiCategory;
    if (bmi < 18.5) {bmiCategory = 'Underweight';}
    else if (bmi < 25) {bmiCategory = 'Normal';}
    else if (bmi < 30) {bmiCategory = 'Overweight';}
    else { bmiCategory = 'Obese';}

    final bgColor = isPCOS ? const Color(0xFF5C1A1A) : const Color(0xFF1A3D1A);
    final accentColor = isPCOS ? Colors.red[300]! : Colors.green[400]!;

    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1C1E),
        foregroundColor: Colors.white,
        title: const Text('PCOS Result'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Main result card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    isPCOS ? 'PCOS DETECTED' : 'NO PCOS DETECTED',
                    style: TextStyle(
                      color: accentColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isPCOS ? Icons.error_outline : Icons.check_circle_outline,
                      color: accentColor,
                      size: 48,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    prediction,
                    style: TextStyle(
                      color: accentColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isPCOS
                        ? 'Please consult a gynaecologist'
                        : 'Keep maintaining a healthy lifestyle',
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'BMI ${bmi.toStringAsFixed(1)} — $bmiCategory',
                      style: const TextStyle(
                          color: Colors.white, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Stats card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF2C2C2E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _statRow(Icons.analytics_outlined, 'Model confidence',
                      confidence.toString(), accentColor),
                  const Divider(color: Colors.white12, height: 24),
                  _statRow(Icons.show_chart, 'Model accuracy', '99.41%',
                      Colors.white),
                  const Divider(color: Colors.white12, height: 24),
                  _statRow(Icons.timer_outlined, 'Risk level',
                      isPCOS ? 'High' : 'Low',
                      isPCOS ? Colors.red[300]! : Colors.green[400]!),
                  const SizedBox(height: 16),
                  // Confidence bar
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Confidence level',
                          style: TextStyle(
                              color: Colors.white70, fontSize: 13)),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: confidenceValue / 100,
                          minHeight: 10,
                          backgroundColor: Colors.white12,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(accentColor),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('0%',
                              style: TextStyle(
                                  color: Colors.white38, fontSize: 11)),
                          Text(confidence.toString(),
                              style: TextStyle(
                                  color: accentColor, fontSize: 11)),
                          const Text('100%',
                              style: TextStyle(
                                  color: Colors.white38, fontSize: 11)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Action button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: Icon(
                  isPCOS ? Icons.local_hospital : Icons.favorite,
                  color: Colors.white,
                ),
                label: Text(
                  isPCOS ? 'Find a doctor' : 'Health tips',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          RecommendationsScreen(hasPCOS: isPCOS),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Disclaimer
            const Text(
              'This is a screening tool, not a medical diagnosis. Please consult a qualified doctor.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white38, fontSize: 12),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _statRow(
      IconData icon, String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white54, size: 18),
            const SizedBox(width: 8),
            Text(label,
                style:
                    const TextStyle(color: Colors.white70, fontSize: 14)),
          ],
        ),
        Text(value,
            style: TextStyle(
                color: valueColor,
                fontSize: 14,
                fontWeight: FontWeight.bold)),
      ],
    );
  }
}