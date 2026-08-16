
import 'package:flutter/material.dart';

class RecommendationsScreen extends StatelessWidget {
  final bool hasPCOS;

  const RecommendationsScreen({super.key, required this.hasPCOS});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recommendations'),
        backgroundColor: Colors.pink.shade300,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasPCOS) ...[
              _sectionTitle('🥗 Foods to Eat'),
              _item('Leafy greens (spinach, kale)'),
              _item('Fruits (berries, apple, papaya)'),
              _item('Whole grains (brown rice, oats)'),
              _item('Nuts and seeds (flaxseed, almonds)'),
              _item('Legumes (lentils, chickpeas)'),
              _item('Fatty fish (salmon, tuna)'),
              const SizedBox(height: 16),
              _sectionTitle('🚫 Foods to Avoid'),
              _item('Junk food & fast food'),
              _item('Sugary drinks & sweets'),
              _item('White bread & refined carbs'),
              _item('Processed & packaged foods'),
              _item('Dairy in excess'),
              const SizedBox(height: 16),
              _sectionTitle('🏃 Recommended Exercises'),
              _item('Yoga (30 mins daily)'),
              _item('Brisk walking (45 mins)'),
              _item('Cycling (low intensity)'),
              _item('Swimming'),
              _item('Light strength training'),
              const SizedBox(height: 16),
              _sectionTitle('💡 Lifestyle Tips'),
              _item('Sleep 7-8 hours daily'),
              _item('Manage stress with meditation'),
              _item('Drink 2-3 litres of water daily'),
              _item('Consult a gynecologist regularly'),
            ] else ...[
              _sectionTitle('✅ Maintenance Tips'),
              _item('Continue eating balanced meals'),
              _item('Exercise at least 3 times a week'),
              _item('Stay hydrated'),
              _item('Get regular health checkups'),
              _item('Maintain healthy weight'),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.popUntil(
                    context, (route) => route.isFirst),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink.shade400,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Go to Home',
                    style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(title,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _item(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.pink, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
