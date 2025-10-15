import 'dart:math' as math;
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ScaffoldExample());
  }
}

class ScaffoldExample extends StatefulWidget {
  const ScaffoldExample({super.key});

  @override
  State<ScaffoldExample> createState() => _ScaffoldExampleState();
}

class _ScaffoldExampleState extends State<ScaffoldExample> {
  int escolhaMaquina = 4, escolhaJogador = 0;
  String resultadoJockei = '';

  void gerarEscolhaMaquina(n){
    setState(() {
      escolhaMaquina = Math.Random().nextInt(3) + 1;
      escolhaJogador = n;
      validarGanhador();
    });
  }

  void validarGanhador(){
    setState((){
      if(escolhaJogador == escolhaMaquina){
        resultadoJockei = 'Empate';
      }else if(escolhaJogador == 2 && escolhaMaquina == 1){
        resultadoJockei = 'Perdeu';
      }else if(escolhaJogador == 3 && escolhaMaquina == 2){
        resultadoJockei = 'Perdeu';
      }else if(escolhaJogador == 1 && escolhaMaquina == 3){
        resultadoJockei = 'Perdeu';
      }else{
        resultadoJockei = 'Você ganhou';
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: 
      AppBar(
            title: Text(
              'Pedra, Papel, Tesoura - APP',
              style: 
                TextStyle(
                  color: Colors.white
                ),
              ),
              centerTitle: true,
            backgroundColor: Colors.black,
          ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Escolha da Maquina',
                style: 
                TextStyle(
                  fontSize: 20
                ),)
            ],
          ),
          CircleAvatar(
            radius: 45,
            backgroundImage: AssetImage('../images/$escolhaMaquina.png'),
          ),

          SizedBox(
            height: 20,
          ),
          Text('Escolha do jogador'),
          SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            
            children: [
              // Pedra
              GestureDetector(
                onTap: (){
                  gerarEscolhaMaquina(1);
                },
                child: CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage('../images/1.png'),
                ),
              ),
              // Papel
              GestureDetector(
                onTap: (){
                  gerarEscolhaMaquina(2);
                },
                child: CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage('../images/2.png'),
                ),
              ),
              // Tesoura
              GestureDetector(
                onTap: (){
                  gerarEscolhaMaquina(3);

                },
                child: CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage('../images/3.png'),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 30,
          ),
          Text(
            resultadoJockei,
            style: 
            TextStyle(
              fontSize: 30
            ),)

        ],
      ),


    );
  }
}