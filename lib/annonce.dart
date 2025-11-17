import 'package:flutter/material.dart';

class Annonce extends StatelessWidget {
  final String complexName;
  final int playersnumber;
  final String datetime;
  final String creatorName;
  final int? id;

  Annonce({required this.complexName, required this.playersnumber, required this.datetime , required this.creatorName , required this.id});
  //transforme dict en un objet de type annonce
  factory Annonce.fromJson(Map<String, dynamic> json) {
  // Gestion de la structure Strapi
  final data = json['attributes'] ?? json;
  
  return Annonce(
    complexName: data['complexName']?.toString() ?? 'Complexe inconnu',
    playersnumber: data['playersNumber'] is int 
        ? data['playersNumber'] 
        : int.tryParse(data['playersNumber']?.toString() ?? '0') ?? 0,
    datetime: data['datetime']?.toString() ?? 'Date inconnue',
    creatorName: data['creatorName']?.toString() ?? 'Créateur inconnu',
    id: json['id'] is int 
        ? json['id'] 
        : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
  );
}
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Container(
        width: 300,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.black,
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Nombre de joueurs
              Row(
                children: [
                  Icon(Icons.people, size: 28, color: Colors.green),
                  SizedBox(width: 8),
                  Text(
                    playersnumber.toString(),
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 10),
                  Text("players", style: TextStyle(fontSize: 16)),
                ],
              ),
              SizedBox(height: 12),
              
              // Nom du complexe
              Text(
                complexName,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 12),
              
              // Date et heure
              Row(
                children: [
                  Icon(Icons.calendar_month, size: 28, color: Colors.green),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      datetime,
                      style: TextStyle(fontSize: 16),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              
              // Créateur
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.pink[400],
                    radius: 20,
                    child: Text(
                      creatorName.isNotEmpty 
                          ? creatorName[0].toUpperCase() 
                          : '?',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      creatorName,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
