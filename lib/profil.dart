import 'package:flutter/material.dart';
import 'package:stage/InputDecoration.dart';
class Profil extends StatefulWidget {
  const Profil({super.key});
  @override
  State<Profil> createState() => _ProfilState();
}

class _ProfilState extends State<Profil> {
  String langage = 'fr';
  Map<String, String> langageImages = {
    'fr': 'lib/assets/images/fr.jpg',
    'en': 'lib/assets/images/en.png',
    'ar': 'lib/assets/images/tn.jpg',
  };
  final TextEditingController nomController = TextEditingController();
  final TextEditingController telephoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  

  bool isEditingNom = false;
  bool isEditingTelephone = false;
  bool isEditingEmail = false;

  void startEditing(String field) {
    setState(() {
      isEditingNom = field == 'nom';
      isEditingTelephone = field == 'telephone';
      isEditingEmail = field == 'email';
      
    });
  }

  void cancelEditing() {
    setState(() {
      isEditingNom = false;
      isEditingTelephone = false;
      isEditingEmail = false;
    });
  }

  void saveEditing() {
    setState(() {
     
      isEditingNom = false;
      isEditingTelephone = false;
      isEditingEmail = false;
    });
  }

  
  @override
  void dispose() {
    nomController.dispose();
    telephoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(180),
        child: Container
        (decoration: BoxDecoration( borderRadius: BorderRadius.only(
      bottomLeft: Radius.circular(40.0), // Arrondi bas-gauche
      bottomRight: Radius.circular(40.0),), // Arrondi bas-droit
    
          color: Colors.green,
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  // Header avec bouton retour et sélecteur de langue
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
                      ),
                      Spacer(),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            langage = langage == 'fr' ? 'en' : 
                                      langage == 'en' ? 'ar' : 'fr';
                          });
                        },
                        icon: Image.asset(
                          langageImages[langage] ?? 'lib/assets/images/fr.png',
                          width: 30,
                          height: 30,
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Informations utilisateur
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.pink[400],
                        radius: 18,
                        child: Text( nomController.text.isNotEmpty  ?nomController.text[0].toUpperCase() : '',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Text(nomController.text.isNotEmpty ? nomController.text : ""
                        ,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 20),
                  
                  // Navigation en bas
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.home, color: Colors.white, size: 24),
                      Icon(Icons.calendar_month, color: Colors.white, size: 24),
                      Icon(Icons.person_2_outlined, color: Colors.white, size: 24),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(height: 20),
            
            // Champ Nom Complet
              TextFormField(
                 validator: (nom) {
  final v = nom?.trim() ?? '';
  if (v.isEmpty) return 'Nom requis';
  if (v.length < 3) return 'Au moins 3 caractères';
  if (!RegExp(r'^[a-zA-ZÀ-ÿ\s]+$').hasMatch(v)) return 'Nom invalide';
  return null;
},
                  controller: nomController,
                  readOnly: !isEditingNom,
                  decoration: Deco('Nom d\'utilisateur', null ,IconButton(onPressed:()=> startEditing('nom') , icon: Icon(Icons.edit)) ),
                  
                ),
             
            
            SizedBox(height: 20),
            
            // Champ Téléphone
            
               TextFormField(
                validator: (telephone) {
  final v = telephone?.trim() ?? '';
  if (v.isEmpty) return 'Téléphone requis';
  if (!RegExp(r'^[0-9+\-\s\(\)]{8,15}$').hasMatch(v)) return 'Numéro invalide';
  return null;
},
                  controller: telephoneController,
                  readOnly: !isEditingTelephone ,
                  decoration: Deco('numerode telephone', null ,IconButton(onPressed:()=> startEditing('telephone') , icon: Icon(Icons.edit)) ),

                  
                ),
             
            
            SizedBox(height: 20),
            
            // Champ Email
              TextFormField(
                validator: (email) {
  final v = email?.trim() ?? '';
  if (v.isEmpty) return 'Email requis';
  if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$').hasMatch(v)) return 'Email invalide';
  return null;
}, 
                  controller: emailController,
                  readOnly: !isEditingEmail,

                  decoration: Deco('email', null ,IconButton(onPressed:()=> startEditing('email') , icon: Icon(Icons.edit)) ),
                 
                ),
              
            
            SizedBox(height: 40),

            // Afficher les boutons en dessous de tous les champs si on édite un champ
            (isEditingNom || isEditingTelephone || isEditingEmail)
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: cancelEditing,
                       child: Container(decoration: BoxDecoration(
                              border: Border.all(
                              color: Colors.black,
                              width: 1.0,
                                ),                      
                      ),                       

                        child: Text('Annuler'),
                      ),),
                      SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: saveEditing,
                       child: Container(decoration: BoxDecoration(
                              border: Border.all(
                              color: Colors.black,
                              width: 1.0,
                                ),                      
                      ),                       
                      child: Text('Enregistrer'),
),),
                    ],
                  )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}

