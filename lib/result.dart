import 'package:flutter/material.dart';
import 'package:quiz/bmi.dart';

class Result extends StatefulWidget {
  const Result({super.key});

  @override
  State<Result> createState() => _ResultState();
}

class _ResultState extends State<Result> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
appBar: AppBar(
   title: Text("Bmi Calculater"),
  centerTitle: true,
),

body: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    Row(
      mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Your result",style: TextStyle(fontSize: 39),)
      ],
    ),
    SizedBox(height: 30,),
     Row(
      mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Normal",style: TextStyle(fontSize: 17),)
      ],
      
     ),
         SizedBox(height: 30,),

      Row(
      mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("22.3",style: TextStyle(fontSize: 77),)
      ],
      ),
          SizedBox(height: 17,),

       Row(
      mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("you have a normal body wedgit good job!",style: TextStyle(fontSize: 17),)
      ],
       ),
        SizedBox(height: 17,),
       Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => Bmi(),));}, child: Text("Re-Calculeter")),
            ],
          )
  ],
  
),


      
    );
  }
}