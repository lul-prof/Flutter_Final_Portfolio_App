import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white10,
      child: Container(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text('Israel Musyoki Mutua.',
              style: TextStyle(
                fontSize: 32,
                color: Colors.white60
              ),
              ),
      
              SizedBox(height: 7.0,),
              FittedBox(
                child: Text(
                  'Software Engineer & Mobile Developer.',
                  style: TextStyle(
                    fontSize: 26.0,
                    fontWeight: FontWeight.w500
                  ),
                  ),
              ),
                SizedBox(
                  height: 10.0,
                ),
              ClipRRect(
                clipBehavior: Clip.none,        
                child: FittedBox(
                  child: InkWell(
                    enableFeedback: true,
                    splashColor: Colors.white54,
                    child: Image.asset(
                      'assets/images/bg_3.png',
                      fit: BoxFit.cover,
                      alignment: AlignmentGeometry.center,
                      ),
                  ),
                ),),
                SizedBox(
                  height: 10.0,
                ),
      
                Text(
                  'I am visionary, team oriented software engineer focused on creating scalable solutions that users love. I have over 2 years of experience in modern frameworks and technologies.',
                  style: TextStyle(
                    fontSize: 15,
                  ),
                  ),
                SizedBox(
                  height: 10.0,
                ),  
            ],
          ),
        ),
      ),
    );
  }
}