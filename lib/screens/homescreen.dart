import 'package:daily_spark/screens/mealsscreen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // الخلفية (استخدمت صورة أكل كمثال)
        Image.network(
          'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=800&q=80',
          fit: BoxFit.cover,
        ),
        // طبقة شفافة سودة عشان الكلام يوضح
        Container(color: Colors.black.withOpacity(0.6)),

        // المحتوى
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Random Meals\n- Food -',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'I can help you choose the right meal',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 40),
            // الزرار اللي بيودي للوجبات
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MealsScreen()),
                );
              },
              child: const Text(
                'Click Here',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
