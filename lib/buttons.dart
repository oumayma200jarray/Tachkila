import 'package:flutter/material.dart';
//import 'package:stage/inscription.dart';
//import 'package:stage/connexion.dart';


Widget buttonIG(String text,Image? image,VoidCallback onPressed){
return SizedBox( width:200,height:50,
child:ElevatedButton( onPressed:onPressed,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white,foregroundColor:Colors.black,side:BorderSide(color:Colors.black),
),
child :image==null 
?Text('inscription',style: TextStyle(fontSize:10, fontWeight: FontWeight.bold ,))
:Row(children:[image,Text('continuer avec google',style: TextStyle(fontSize:10, fontWeight: FontWeight.bold ,)),])),
);
}
Widget buttonC(String text,VoidCallback onPressed){
  return SizedBox( width:200,height:50,
child: ElevatedButton(  onPressed:onPressed,
            style: ElevatedButton.styleFrom(backgroundColor:Colors.green,foregroundColor:Colors.white,side:BorderSide(color:Colors.black),
),child:Center(child:Text('Connexion',style: TextStyle(fontSize:10, fontWeight: FontWeight.bold ))),));}
   