import 'package:flutter/material.dart';

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  TextEditingController controller1=TextEditingController();
  TextEditingController controller2=TextEditingController();
  void checkInput(){
    if(controller1.text.isEmpty || controller2.text.isEmpty){
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: Colors.redAccent,
            title: const Text('Error'),
            content: const Text('Please fill all the fields'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Center(child: const Text('OK')),
              ),
            ],
          );
        },
      );
    }else{
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: Colors.greenAccent,
            titleTextStyle: TextStyle(
              color: Colors.black,
            ),
            title: Center(
              child: const Text('Success',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 22.0,
              ),
              ),
            ),
            content: const Text('Message submitted successfully',
            style: TextStyle(
              color: Colors.black,
            ),),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  // Clear the fields after successful submission
                  controller1.clear();
                  controller2.clear();
                },
                child: Center(
                  child: const Text('OK',
                  style: TextStyle(
                    color: Colors.black
                  ),
                  ),
                ),
              ),
            ],
          );
        },
      );
    }
  }
  @override
  void dispose() {
    controller1.dispose();
    controller2.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation:4,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextFormField(
              
              controller: controller1,
              decoration: InputDecoration(
                hintText: 'Email Address',
                icon: Icon(Icons.email),
                border: OutlineInputBorder()),
                onEditingComplete: () {
                  setState(() {
                    
                  });
                },
            ),
            SizedBox(height: 10.0,),

            TextFormField(
              controller: controller2,
              decoration: InputDecoration(
                hintText: 'Your Message',
                icon: Icon(Icons.message),
                border: OutlineInputBorder()),
                
            ),

            SizedBox(height: 10.0,),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white12,
                elevation: 4.0,
              ),
              onPressed: checkInput,
              label: Text('Submit'),
              icon: const Icon(Icons.send),
              ),
 
          ],
          
        ),
        
      ),
      
    );
  }
}