import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isSwitched1=true;
  bool isSwitched2=false;
  bool isSwitched3=true;
  bool isSwitched4=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text('Allow Unknown Installs'),
                      SizedBox(width: 200.0,),
                      Switch.adaptive(
                        value: isSwitched1, 
                        onChanged: (value) {
                          setState(() {
                            isSwitched1=!isSwitched1;
                          });
                        },),
                    ],
                  ),
                ),
              ),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text('Location'),
                      SizedBox(width: 290.0,),
                      Switch.adaptive(
                        value: isSwitched2, 
                        onChanged: (value) {
                          setState(() {
                            isSwitched2=!isSwitched2;
                          });
                        },),
                    ],
                  ),
                ),
              ),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text('Change Theme'),
                      SizedBox(width: 250.0,),
                      Switch.adaptive(
                        value: isSwitched3, 
                        onChanged: (value) {
                          setState(() {
                            isSwitched3=!isSwitched3;
                          });
                        },),
                    ],
                  ),
                ),
              ),

              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text('Trust Admins'),
                      SizedBox(width: 260.0,),
                      Switch.adaptive(
                        value: isSwitched4, 
                        onChanged: (value) {
                          setState(() {
                            isSwitched4=!isSwitched4;
                          });
                        },),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30,),
              ElevatedButton.icon(
                onPressed: (){
                  showDialog(context: context, 
                  builder: (context) {
                    return AlertDialog(
                      backgroundColor: Colors.green,
                      title: Text('Success'),
                      content: Text('Settings Saved Sccessfully!'),
                      actions: [
                        Center(
                          child: TextButton(
                            onPressed: 
                            () {
                              Navigator.pop(context);
                            }, 
                            child: Text('OK'),
                            ),
                        ),
                      ],
                    );
                  },
                  );
              }, 
              label: Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}