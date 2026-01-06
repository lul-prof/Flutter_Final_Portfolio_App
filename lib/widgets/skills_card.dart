import 'package:flutter/material.dart';

class SkillsCard extends StatelessWidget {
  const SkillsCard({super.key,
  required this.title,
  required this.items,
  required this.icon,
  required this.color
  });

  final String title;
  final List<String> items;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation:4,
      color: color.withOpacity(0.2),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 20.0,),
            Icon(
              icon,
              size: 40.0,
              color: color,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 15.0,),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
        
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: items.map((item){
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(item,
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              
              ),
              
          ],
          
        ),
      ),
      
    );
  }
}