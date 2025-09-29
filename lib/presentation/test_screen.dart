import 'dart:math';
import 'package:bhf_customers/presentation/brand_view.dart';
import 'package:flutter/material.dart';

class TestScreen extends StatelessWidget {
  final List<List<Color>> pastelGradients = List.generate(
    10,
        (index) => _generatePastelGradient(),
  );

  static List<Color> _generatePastelGradient() {
    final pastelBase = [
      Color(0xFFB299FF),
      Color(0xFF8C6EFF),
      Color(0xFF98F5E1),
      Color(0xFF73D8C0),
      Color(0xFFFFC2E2),
      Color(0xFFFCB1FF),
    ];
    final rand = Random();
    final color1 = pastelBase[rand.nextInt(pastelBase.length)];
    final color2 = pastelBase[rand.nextInt(pastelBase.length)];
    return [color1, color2];
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color(0xFFF1F0FB),
        appBar: AppBar(
          title: Text('Flutter UI Test'),
          backgroundColor: Colors.deepPurple,
        ),
        body: Padding(
          padding: const EdgeInsets.only(bottom: 20.0, left: 12.0, right: 12.0),
          child: Column(

            children: [
              SizedBox(height: 16),

              SizedBox(height: 16),
              Expanded(child:
              GridView.builder(
                itemCount: 10,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 30,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 40.0), // Fix: add top space
                    child: buildCard(pastelGradients[index]),
                  );
                },
              ),),
            ],
          )
        ),
      ),
    );
  }

  Widget buildCard(List<Color> bgColor) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        // Card container
        Container(
          width: double.infinity,
          padding: EdgeInsets.only(top: 60, bottom: 20, left: 16, right: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: bgColor,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Popular Illustration",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "₦2,300.99",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        // Floating image
        Positioned(
          top: -30,
          child: ClipRRect(
            child: Container(
              width: 110,
              height: 110,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orangeAccent,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Image.asset(
                'assets/images/user.png', // Ensure this image exists
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
