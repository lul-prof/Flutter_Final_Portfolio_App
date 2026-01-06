import 'package:flutter/material.dart';
import 'package:my_portfolio_app/widgets/skills_card.dart';

class SkillsPages extends StatelessWidget {
  const SkillsPages({super.key});

  final List<Map<String,dynamic>>skills=const[
    {
      'title':'Programming & Coding',
      'items':['Python','Javascript','Dart','C++'],
      'icon': Icons.code,
      'color': Colors.blue,
    },
    {
      'title':'Mobile Development',
      'items':['Flutter'],
      'icon': Icons.phone_android,
      'color': Colors.green,
    },
    {
      'title':'Backend Development',
      'items':['Flask','Node Js','Express Js','Jaspr'],
      'icon': Icons.storage,
      'color': Colors.purple
    },
    {
      'title':'Frontend Development',
      'items':['React JS','Jaspr'],
      'icon': Icons.web,
      'color': Colors.orange,
    },
    {
      'title':'API Testing',
      'items':['Posman','Thunder Client'],
      'icon': Icons.api,
      'color': Colors.teal,
    },
    {
      'title':'Payment Integration',
      'items':['Mpesa','PayPal','Razorpay'],
      'icon': Icons.payment,
      'color': Colors.amber,
    },
    {
      'title': 'Cloud Deployment',
      'items': ['Google Cloud', 'Heroku', 'Vercel', 'Render', 'AWS'],
      'icon': Icons.cloud,
      'color': Colors.indigo,
    }
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth=MediaQuery.of(context).size.width;
    final crossAxisCount=screenWidth>600?3:2<400?1:0;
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
          leading: IconButton(onPressed: (){
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back)),
        ),
      body: SingleChildScrollView(
        child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              itemCount: skills.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio:screenWidth>600?0.9:0.9,
                ), 
              itemBuilder: (context, index) {
                return SkillsCard(
                  title:skills[index]['title'], 
                  items: skills[index]['items'], 
                  icon: skills[index]['icon'], 
                  color: skills[index]['color']
                  );
              },
              ),
            
          ],
        ),
            ),
      ),
        ),
       
      );
  
  }
}