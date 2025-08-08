import 'package:coffe_shop/Controller/SharedPreferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartStorage {
  static final List<Map> _listado = [];
  static List<String>? almacenamiento = [];


  Future<List<String>> obtenerLista() async {
    final modes = await CheckSharedPreferences().getOptions();
    return await modes[3];
    
  }

  Future<void> anadirLista(value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('listado', value);
    
  }
  void addItemToList(Map valor){

    obtenerLista().then((value){
      almacenamiento = value;
      if (almacenamiento == null){
        almacenamiento = [];
        almacenamiento?.add(valor['title']);
        anadirLista(almacenamiento);
      }
      else{
        if(almacenamiento!.length < 5){
          almacenamiento?.add(valor['title']);
          anadirLista(almacenamiento);
        }
        else{
          print("La lista esta llena de items");
        }
      }
    });
  }

  
  void removeItemFromList(Map value){
    _listado.remove(value);
  }
}