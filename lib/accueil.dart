import 'package:flutter/material.dart';
import 'package:stage/ApiService.dart';
import 'package:stage/annonce.dart';
import 'package:stage/Complexe.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:stage/GlobalController.dart';

  class Accueil extends StatefulWidget{
  const Accueil({Key? key}) : super(key: key);

  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {

  int _selectedIndex = 0;
  List<Annonce> announcement = [];
  //List<Complexe> Complex = [];
  bool isLoadingAnnonces = true;
  bool isLoadingComplexes = true;

void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
         // Ta page profil
  
 switch (index) {
      case 0:
        // Accueil - déjà sur cette page
        break;
      case 1:
        Navigator.pushNamed(context, '/annonce');
        break;
      case 2:
        Navigator.pushNamed(context, '/calendrier');
        break;
      case 3:
        Navigator.pushNamed(context, '/profil');
        break;
    }
  }
  /*final List<Annonce> annonces = [
    Annonce(
      date: '3/8/2025 10:00', 
      nom: 'Ahmed Cherif'
    ),
    Annonce(
      date: '4/5/2025 14:00',
      nom: 'Ali ben Ahmed'
    ),
    Annonce(
      date: '3/8/2025 10:00', 
      nom: 'Ahmed Cherif'
    ),
    Annonce(
      date: '4/5/2025 14:00',
      nom: 'Ali ben Ahmed'
    ),
  ];

  final List<Complexe> Complexes = [
    Complexe(
      image: Image.asset('lib/assets/images/foot.jpeg', width:double.infinity, height: 150 ,fit: BoxFit.fitWidth,),
      text: 'Royal Pro Academy',
      localisation: 'Sousse',
      position: Position(latitude: 35.8256, longitude: 10.63699),
    ),
    Complexe(
      image: Image.asset('lib/assets/images/stade.jpeg', width: double.infinity, height: 150,fit: BoxFit.fitWidth,),
      text: 'Campno Akacha',
      localisation: 'Mahdia',
      position: Position(latitude: 35.5047, longitude: 11.0622),
    ),
    Complexe(
      image: Image.asset('lib/assets/images/foot.jpeg', width:double.infinity, height: 150,fit: BoxFit.fitWidth,),
      text: 'Royal Pro Academy',
      localisation: 'Sfax',
      position: Position(latitude: 34.7406, longitude: 10.7603),
    ),
    Complexe(
      image: Image.asset('lib/assets/images/stade.jpeg', width: double.infinity, height: 150,fit: BoxFit.fitWidth,),
      text: 'Campno Akacha',
      localisation: 'Tunis',
      position: Position(latitude: 35.8250, longitude: 10.5230), // 
    ),
  ];*/
   
@override
void initState() {
  super.initState();
 
loadAnnonces(); // ← Appel direct
loadComplexes();

  }
 
 Future<void> loadComplexes() async {
  try {
    print("Début du chargement des complexes...");
    final complexesList = await Apiservice().fetchComplexes();
    print("✅ Complexes chargés: ${complexesList.length}");

    setState(() {
      GlobalController.Complex = List<Complexe>.from(complexesList); // <<< MAJ ICI
      isLoadingComplexes = false;
    });
  } catch (e) {
    print("❌ ERREUR loadComplexes: $e");
    setState(() {
      isLoadingComplexes = false;
    });
  }
}

  Future<void> loadAnnonces() async {
  try {
    final annoncesList = await Apiservice().fetchAnnonces();
    print(" Annonces chargées: ${annoncesList.length}");
    setState(() {
      announcement = List<Annonce>.from(annoncesList); 
      isLoadingAnnonces = false;
    });
  } catch (e) {
    print(" ERREUR loadAnnonces: $e");
    setState(() {
      isLoadingAnnonces = false;
    });
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       
      body: SafeArea(
        
        child: Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.white,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0), // pour éviter le collage aux bords
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Barre du haut
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/profil');
                        },
                        icon: CircleAvatar(
                          backgroundColor: Colors.pink[400],
                          radius: 18,
                        child: Text(GlobalController.emailFirstChar),
                        ),
                       ) ,
                      Spacer(),
                      Text('Accueil', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25,)),
                      Spacer(),
                      Icon(Icons.notifications),
                    ],
                  ),
                  SizedBox(height: 10),
                  // Dernières annonces
                  Row(
                    children: [
                      Text('Dernières Annonces',style: TextStyle(fontWeight: FontWeight.bold , fontSize: 25,),),
                      Spacer(),
                      GestureDetector(
                        child: Text('Voir Tout', style: TextStyle(color: Colors.green)),
                      )
                    ],
                  ),
                  SizedBox(height: 10),
                  Container(
                    height: 300, // Augmenté pour éviter l'overflow
                    child: isLoadingAnnonces
                        ? Center(child: CircularProgressIndicator(color: Colors.green))
                        : announcement.isEmpty
                            ? Center(child: Text("Aucune annonce disponible"))
                            : ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: announcement.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: announcement[index],
                                  );
                                },
                              ),
                  ),
                  SizedBox(height: 40),
                  // Complexes populaires
                  Row(
                    children: [
                      Text('Complexes Populaires',style:TextStyle(fontWeight: FontWeight.bold)),
                      Spacer(),
                      GestureDetector(
                        child: Text('Voir Tout', style: TextStyle(color: Colors.green)),
                      )
                    ],
                  ),
                  SizedBox(height: 10),
                  Container(
  height: 300,
  child: isLoadingComplexes
      ? Center(child: CircularProgressIndicator(color: Colors.green))
      : (GlobalController.Complex).isEmpty
          ? Center(child: Text("Aucun complexe disponible"))
          : ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: GlobalController.Complex.length,
              itemBuilder: (context, index) { 
                return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: GlobalController.Complex[index], // ✅ directement
    );
  },
)
),
                  SizedBox(height: 40),
                  // Trouver des complexes à proximité
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 6)
                      ],
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 8.0,
                          left: 8.0,
                          child: Text(
                            'Trouver des Complexes à Proximité',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                        ),
                        Positioned(
                          top: 40.0,
                          left: 8.0,
                          child: Text(
                            'Découvrez les complexes sportifs autour de vous',
                            style: TextStyle(color: Colors.black, fontSize: 14),
                          ),
                        ),
                        Positioned(
                          bottom: 8.0,
                          right: 8.0,
                          child: TextButton.icon(
                            icon: Icon(Icons.map_outlined, color: Colors.green[700]),
                            label: Text('Ouvrir la carte', style: TextStyle(color: Colors.green[700])),
                            onPressed: () => Navigator.pushNamed(context, '/map'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: CurvedNavigationBar(
        index: _selectedIndex,
        backgroundColor: Colors.white,
        color: Colors.green,
        buttonBackgroundColor: Colors.grey,
        items: const <Widget>[
          Icon(Icons.home, size: 30),
          Icon(Icons.arrow_upward_outlined, size: 30),
          Icon(Icons.calendar_today, size: 30),
          Icon(Icons.person, size: 30),
        ],
        onTap: _onItemTapped,
      ));
  }
}