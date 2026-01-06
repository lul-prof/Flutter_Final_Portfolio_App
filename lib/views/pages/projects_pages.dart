import 'package:flutter/material.dart';
import 'package:my_portfolio_app/widgets/projects_card.dart';

class ProjectsPages extends StatelessWidget {
  const ProjectsPages({super.key});

  final List<Map<String,dynamic>>projects=const[
    {
      'title':'AI Medical Diagnosis System',
      'description':'An intelligent healthcare application that leverages artificial intelligence to assist in medical diagnostics, helping healthcare professionals make more accurate and timely diagnoses through machine learning algorithms.',
      'picture':'assets/images/proj_1.png',
      'site':'https://ai-medical-diagnosis-system.onrender.com/'
    },
    {
      'title':'Wazicop',
      'description':'A real-time online policing and crime reporting system that enables citizens to report incidents instantly and allows law enforcement to respond more efficiently to public safety concerns.',
      'picture':'assets/images/proj_2.png',
      'site':'https://wazicop-1-0.onrender.com/'
    },
    {
      'title':'MERN Chat Web App',
      'description':'A full-stack real-time messaging application built with MongoDB, Express.js, React, and Node.js, featuring instant communication capabilities and a responsive user interface.',
      'picture':'assets/images/proj_3.png',
      'site':'https://tubonge-react-app.vercel.app/'
    },
    {
      'title':'MERN Food Ordering web app',
      'description':'A comprehensive online food ordering platform developed using the MERN stack, allowing users to browse menus, place orders, and track deliveries with an intuitive interface',
      'picture':'assets/images/proj_4.png',
      'site':'https://foodie-store-react-app.vercel.app/'
    },
    {
      'title':'MERN Multi vendor Ecommerce Platform',
      'description':'A sophisticated ecommerce marketplace built with the MERN stack that supports multiple vendors, enabling sellers to manage their stores while customers enjoy a seamless shopping experience across various merchants',
      'picture':'assets/images/proj_5.png',
      'site':'https://forever-market-place.vercel.app/'
    },
    {
      'title':'AttacheePro',
      'description':'An industrial attachment management system designed to streamline the coordination and tracking of student internships, facilitating communication between educational institutions, students, and host organizations.',
      'picture':'assets/images/proj_6.png',
      'site':'https://attachee-pro-b2vt.onrender.com/'
    },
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
        body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: GridView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: projects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio:screenWidth>600?0.9:0.65,
              ), 
            itemBuilder: (context, index) {
              return ProjectsCard(
                title: projects[index]['title'], 
                description: projects[index]['description'], 
                picture: projects[index]['picture'], 
                site: projects[index]['site'],
                );
            },),
        ),
      ),
      ),
    );
  }
}