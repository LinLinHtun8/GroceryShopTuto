import 'package:flutter/material.dart';
import 'package:goge_ytb_pj/homepage.dart';
import 'package:google_fonts/google_fonts.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          //logo
          Padding(
            padding: EdgeInsets.only(top: 120, bottom: 80, left: 80, right: 80),
              child: Image.asset("lib/images/avocado.png")
          ),


          //we delivered good at your door step
          Padding(
            padding: EdgeInsets.all(20),
            child: Text("We Delivered Groceries at  your door step",
              style: GoogleFonts.notoSerif(
                fontSize: 36,
                fontWeight: FontWeight.bold
              ),
              textAlign: TextAlign.center,
            ),
          ),

          //fresh items everyday
          Text("Fresh items Everyday",
          style: TextStyle(
            color: Colors.grey
          ),),

        const Spacer(),

        //get started bottom
          GestureDetector(
            onTap: ()=> Navigator.push(context, MaterialPageRoute(builder: (context)=> Homepage())),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(8)
              ),
              padding: EdgeInsets.all(24),
              child: Text("Get Started",
              style: TextStyle(
                color: Colors.white
              ),),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
