import 'package:flutter/material.dart';
import 'package:my_portfolio_app/views/pages/contacts_page.dart';
import 'package:my_portfolio_app/views/pages/profile_page.dart';
import 'package:my_portfolio_app/views/pages/projects_page.dart';
import 'package:my_portfolio_app/views/pages/skills_page.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Column(
          children: [
            SizedBox(height: 10.0,),
            ProfilePage(),
            SizedBox(height: 20.0,),
            Text(
              'Skills',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 22.0,
                letterSpacing: 10.0
              ),
              ),
              Padding(
                padding: const EdgeInsetsGeometry.symmetric(horizontal: 20.0,vertical: 0),
                child: Divider(
                  color: Colors.blueGrey,
                  
                ),
              ),
              SizedBox(height: 20.0,),
            SkillsPage(),
            SizedBox(height: 20.0,),
            Text(
              'Projects',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 22.0,
                letterSpacing: 10.0
              ),
              ),
              Padding(
                padding: const EdgeInsetsGeometry.symmetric(horizontal: 20.0,vertical: 0),
                child: Divider(
                  color: Colors.blueGrey,
                  
                ),
              ),
              SizedBox(height:20.0 ,),
            ProjectsPage(),
            SizedBox(height: 18.0,),
            Text(
              'Contact Me',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 22.0,
                letterSpacing: 10.0
              ),
              ),
              Padding(
                padding: const EdgeInsetsGeometry.symmetric(horizontal: 15.0,vertical: 0),
                child: Divider(
                  color: Colors.blueGrey,
                  
                ),
              ),
            ContactsPage(),
            SizedBox(height: 10.0,),
          ],
        ),
      ),
    );
  }
}