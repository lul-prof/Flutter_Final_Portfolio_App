import 'package:flutter/material.dart';
import 'package:my_portfolio_app/views/pages/home_page.dart';
import 'package:my_portfolio_app/widgets/drawer_widget.dart';
import 'package:my_portfolio_app/widgets/navbar_widget.dart';


void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blueAccent,
          centerTitle: true,
          
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurpleAccent,
          brightness: Brightness.dark,
         ),
      ),

      home: Scaffold(
        appBar: AppBar(
          title: FittedBox(
            fit: BoxFit.cover,
            child: Text(
              'My Portfolio App',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 22.0,
                letterSpacing: 5.0,
                wordSpacing: 5.0,
              ),
              ),
          ),
          
        ),

        drawer:  DrawerWidget(),

        bottomNavigationBar:NavbarWidget(),  

        body:HomePage(),
      ),
    );
  }
}
