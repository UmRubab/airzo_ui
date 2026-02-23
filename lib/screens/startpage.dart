import 'package:flutter/material.dart';

import 'Home page.dart';

class Startpage extends StatelessWidget {
  const Startpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage('assets/images/headphone.jpeg')),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            SizedBox(height: 300,),
            Flexible(

              child: Column(
                children: [
                  Text('.old tracks',style: TextStyle(color: Colors.white,fontWeight:FontWeight.bold,
                  fontSize: 40),),
                  SizedBox(height: 5,),
                  Text('With new',style: TextStyle(color: Colors.white,fontWeight:FontWeight.bold,
                      fontSize: 60),),
                  SizedBox(height: 5,),
                  Text('Sound',style: TextStyle(color: Colors.white,fontWeight:FontWeight.bold,
                      fontSize: 70),),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Homepage()));
              },
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.pink.shade200,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text('Get Started',)),
            ),
          ],
        ),
      ),
    );
  }
}
