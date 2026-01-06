import 'package:flutter/material.dart';
import 'package:my_portfolio_app/views/pages/settings_page.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.blueAccent,
      width: 250,
      child: ListView(
        padding: EdgeInsets.zero,
        children:<Widget> [
          DrawerHeader(
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              image: DecorationImage(image: AssetImage('assets/images/bg_1.png'),),
            ),
            curve: Curves.bounceInOut,
            duration: Duration(seconds: 2),
            child: 
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              
              Text('</>',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 18.0,
              ),
              ),
              
            ],
          ),
          ),

          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.design_services),
            title: const Text('Services'),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.call),
            title: const Text('Contacts'),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) {
              return SettingsPage();
            },),);
            },
          ),

          SizedBox(
            height: 25.0,
          ),
          EndDrawerButton(
            style: ButtonStyle(
              animationDuration: Duration(seconds: 3),
              enableFeedback: true,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
        
      ),
    
    );
  }
}