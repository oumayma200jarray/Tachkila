import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_animations/flutter_map_animations.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:stage/GlobalController.dart';
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with TickerProviderStateMixin {
  late final _animatedMapController = AnimatedMapController(vsync: this);
  LatLng? currentLocation;

 // @override
  void initState(){
    super.initState();
    //  print("Positions dans map.dart : ${GlobalController.positions}");

    _requestLocationPermission();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _goToMyLocation();
    });
  
  
  _requestLocationPermission();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    _goToMyLocation();
  });
}

  
  
// Position connue 2

  Future <void> _requestLocationPermission() async{
     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
     if(!serviceEnabled){ return Future.error('service desactivé');}
     else{
      LocationPermission permission =await Geolocator.checkPermission();
      if (permission== LocationPermission.denied) permission=await Geolocator.requestPermission();
      if(permission== LocationPermission.denied){
        Future.error('location permissions are denied');
      }}}
      Future<void> _goToMyLocation() async{
        try{
    final geoPosition = await Geolocator.getCurrentPosition();
          setState(() {
      currentLocation = LatLng(geoPosition.latitude, geoPosition.longitude);
          });

          _animatedMapController.animateTo(dest:currentLocation!,zoom:  14);
              } catch(e){
                print('error getting location: $e');
              }
      }
  Widget build(BuildContext context) {
    return Scaffold(
      body: FlutterMap(
        mapController: _animatedMapController.mapController,
        options: MapOptions(
        initialCenter: currentLocation ??
      (GlobalController.Complex.isNotEmpty
      ? LatLng(
          GlobalController.Complex.first.latitude,
          GlobalController.Complex.first.longitude)
      : LatLng(35.8256 , 10.63699)),
      initialZoom: 13,
      ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.app',
          ), //affichage des images formant le map

         MarkerLayer(
      markers: [
        // Marqueur pour la position actuelle (bleu)
        if (currentLocation != null)
          Marker(
            point: currentLocation!,
            width: 40,
            height: 40,
            child: Icon(Icons.my_location, color: Colors.blue, size: 40),
          ),
        // Marqueurs pour chaque position de la liste (rouge)
        //(GlobalController.popList)          

  ...GlobalController.Complex.map((c) => Marker(
  point: LatLng( c.latitude,c.longitude),
  width: 40,
  height: 40,
  child: TextButton(
    //icon: const Icon(Icons.location_on, color: Colors.red, size: 40),
    onPressed: () {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(c.name),
          content: c, // ou composez un contenu personnalisé
          actions: [
           Center(child: Container(color: Colors.green,child: TextButton(onPressed: () => Navigator.pushNamed(context, '/calendrier'), child: const Text('réserver')))),
          ],
        ),
      );
    },
    style: TextButton.styleFrom(padding: EdgeInsets.zero),
  child: Image.asset('lib/assets/images/str.png', width: 100, height: 60),
    
  ),
)),

        
      ])], ));   
  }
}
