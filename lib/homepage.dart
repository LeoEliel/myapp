import 'package:flutter/material.dart';
import 'dart:math' as math;

class HomePage extends StatefulWidget {
  
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var numberMachine = 1;
  var numberUser = 1;

  void numberRandomizerMachine(){
    setState((){
      numberMachine = math.Random().nextInt(2) + 1;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('A escolha foi: $numberMachine'))
      );
    });
  }
  void numberRandomizerUser(){
    setState((){
      numberUser = math.Random().nextInt(2) + 1;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('A escolha foi: $numberUser'))
      );
    });
  }

  void winnerAnnouncer(){
    
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: Text(
            'Pedra, Papel e Tesoura - APP',
            style: TextStyle(color: Colors.white),
          ), 
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
            Text('Escolha da máquina'),
            GestureDetector(
              onTap: numberRandomizerMachine,
              child:
                CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage('../images/4.png'),
                ),
            ),
            Text('Escolha do jogador'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:[
                GestureDetector(
                  onTap: numberRandomizerUser,
                  child:
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage('../images/1.png'),
                    ),
                ),
                GestureDetector(
                  onTap: numberRandomizerUser,
                  child:
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage('../images/2.png'),
                  ),
                ),
                GestureDetector(
                  onTap: numberRandomizerUser,
                  child:
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage('../images/3.png'),
                    ),  
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}