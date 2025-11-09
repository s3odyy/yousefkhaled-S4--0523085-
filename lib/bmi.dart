
import 'package:flutter/material.dart';
import 'package:quiz/result.dart';

class Bmi extends StatefulWidget {
  const Bmi({super.key});

  @override
  State<Bmi> createState() => _BmiState();
}

class _BmiState extends State<Bmi> {
  int c=0;
    int e=0;
    int t=0;
    

  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(

  title: Text("Bmi Calculater"),
  centerTitle: true,
  
),

body: Padding(
  padding:  EdgeInsets.all(16.0),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: 
            [
              IconButton(onPressed: (){}, icon: Icon(Icons.male),iconSize: 100,),
              Text("Male"),
            ],
          ),
          Column(
            children: 
            [
              IconButton(onPressed: (){}, icon: Icon(Icons.female),iconSize: 100,),
              Text("Female"),
            ],
          ),
        ],
      ),

      const SizedBox(height: 40),

      Column(
        children: 
        [
          Text("cm", style: TextStyle(fontSize: 24)),
          Slider(
            value: t.toDouble(),
          max: 220,
            onChanged: (value) {
              setState(() {
                t = value.toInt();
              });
            },
          ),
          Text("$t", style: TextStyle(fontSize: 20)),
        ],
      ),

      const SizedBox(height: 40),

      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children:
         [
          Column(
            children:
             [
              Text("Weight", style: TextStyle(fontSize: 24)),
              Text("$e", style: TextStyle(fontSize: 32)),
              Row(
                children:
                 [
                  FloatingActionButton
                  (
                    onPressed: () {
                      setState(() {
                        e++;
                      });
                    },
                    child: Icon(Icons.add),
                  ),
                  SizedBox(width: 10),
                  FloatingActionButton
                  (
                    onPressed: () {
                      setState(() {
                        e--;
                      });
                    },
                    child: Icon(Icons.remove),
                  ),
                ],
              ),
            ],
          ),
          Column(
            children: [
              Text("Age", style: TextStyle(fontSize: 24)),
              Text("$c", style: TextStyle(fontSize: 32)),
              Row(
                children: [
                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        c++;
                      });
                    },
                    child: Icon(Icons.add),
                  ),
                  SizedBox(width: 10),
                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        c--;
                      });
                    },
                    child: Icon(Icons.remove),
                  ),
                ],
                
              ),
            ],
          ),
         
        ],
      ),
      SizedBox(height: 17,),
       Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             TextButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => Result(),));}, child: Text("Calculeter")),
            ],
          )
    ],
  ),
),


);
    
  }
}  