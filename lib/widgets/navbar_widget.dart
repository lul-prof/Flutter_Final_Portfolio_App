import 'package:flutter/material.dart';
import 'package:my_portfolio_app/views/pages/projects_pages.dart';
import 'package:my_portfolio_app/views/pages/skills_pages.dart';


class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.blueAccent,
      enableFeedback: true,
      selectedItemColor: Colors.black,
      onTap: (value) {
        
      },
      
      items: [
      BottomNavigationBarItem(
        label: 'Home',
        icon: IconButton(
          onPressed: (){
            
          }, 
          icon: Icon(Icons.home
          ),),),

          BottomNavigationBarItem(
        label: 'Projects',
        icon: IconButton(
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return ProjectsPages();
            },),);

          }, 
          icon: Icon(Icons.work
          ),),),

          BottomNavigationBarItem(
        label: 'Skills',
        icon: IconButton(
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return SkillsPages();
            },),);
          }, 
          icon: Icon(Icons.military_tech
          ),),),
    ],);
  }
}