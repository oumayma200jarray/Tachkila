
import 'package:stage/Complexe.dart';
import 'package:stage/Annonce.dart';

class GlobalController {
  static String email = "";
  static List<Complexe> Complex=[];
  static List<Annonce > announcement=[];
  
  static String get emailFirstChar {
    return email.isNotEmpty ? email[0].toUpperCase() : "?";
  }
 /* static List<Position> get posList{
    return positions ;
  }*/
}