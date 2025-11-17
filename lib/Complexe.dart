import 'package:flutter/material.dart';
//import 'package:flutter_map/flutter_map.dart';
import 'package:stage/space.dart';
// ignore: must_be_immutable
class Complexe extends StatelessWidget {
  //final Image image;
  final String name;
final double longitude;
  final double latitude; 
  final String description;
 final int id;

  Complexe({ required this.name, 
  required this.longitude,required this.latitude,required this.description,required this.id });
  factory Complexe.fromJson(Map<String, dynamic> json) {
  // Gestion de la structure Strapi
  final data = json['attributes'] ?? json;
  
  return Complexe(
    name: data['name'] ?? '',
    longitude: (data['longitude'] is num) ? data['longitude'].toDouble() : 0.0,
    latitude: (data['latitude'] is num) ? data['latitude'].toDouble() : 0.0,
    description: data['description'] ?? '',
    id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
  );
}

  
  @override
  Widget build(BuildContext context) {
    return  
        Padding(
        padding: EdgeInsets.all(16.0),
              child: Container(
              width: 300,
               
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(18.0),
              ),
             
                child: Column(   mainAxisSize: MainAxisSize.min, 

                  children: [
                     ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(18.0),
                          topRight: Radius.circular(18.0),
                        ),
                        child: SizedBox(
                          width: double.infinity,
                         // child: image,
                        ),
                      ),
                          Text(
                            name, 
                            style: TextStyle(
                              fontWeight: FontWeight.bold, 
                              fontSize: 18
                            )
                          ),
                          Space.small,
                          Row(
                            children: [
                              Icon(Icons.location_on, size: 20,color: Colors.green,),
                              Space.small,
                              Expanded(
                                child: Text(
                                  description,
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ]
                          ),
                        ]
                      ),
                  
                  
         ) );
            
  }
}