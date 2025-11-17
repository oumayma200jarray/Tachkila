import 'package:flutter/material.dart';
import 'package:stage/accueil.dart';
import 'package:stage/profil.dart';
import 'package:stage/buttons.dart';
import 'package:stage/space.dart';
import 'package:stage/connexion.dart';
import 'package:stage/inscription.dart';
import 'package:stage/map.dart';
import 'package:stage/Calendrier.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tachkila',
      debugShowCheckedModeBanner: false, 
      home: const Ppage(),

      routes: {
        '/Connexion': (context) => Connexion(),
        '/inscription': (context) => Inscription(),
        '/profil': (context) => Profil(),
        '/accueil': (context) => Accueil(),
        '/map': (context) => MapScreen(), 
        '/calendrier': (context) => Calendrier(),

      },
    );
  }
}

class Ppage extends StatelessWidget {
  const Ppage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Center(
          child: Column( mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Bienvenue', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text('Sur notre Nouvelle Application', style: TextStyle(fontSize: 20)),
              Space.small,
              Image.asset('lib/assets/images/tachkila_logo_full.png', width: 400, height: 400),
              buttonC('Connexion', ()=>Navigator.pushNamed(context,'/Connexion')),
              Space.small,
                           
              buttonIG('Inscription',null, ()=>Navigator.pushNamed(context,'/inscription')),

              Space.small,
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey, thickness: 1, endIndent: 10)),
                  Text('OU', style: TextStyle(fontSize: 10)),
                  Expanded(child: Divider(color: Colors.grey, thickness: 1, indent: 10)),
                  SizedBox(height: 15),
                ],
              ),
              
              
              Space.medium,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 53, height: 53, color: Colors.black, child: Image.asset('lib/assets/images/fac.png')),
                  Space.medium,
                  Container(width: 53, height: 53, color: Colors.black, child: Image.asset('lib/assets/images/mail.png')),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

