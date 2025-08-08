import 'package:shared_preferences/shared_preferences.dart';

class CheckSharedPreferences{
  bool? _checkBox = false;
  String? _user = 'none';
  int? _privilege = 0;
  List<String>? _listado = [];
  List<dynamic> _opciones = [];


  Future<void> _fetchSharedPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _checkNull(prefs);
 
  }


  void _checkNull(SharedPreferences value){
    if(value.getBool('darkMode') == null){
      _checkBox = false;
    }
    else{
      _checkBox = value.getBool('darkMode');
    }
    if(value.getString('user') == null){
      _user = 'none';
    }
    else{
      _user = value.getString('user');
    }
    if(value.getInt('privilege') == null) {
      _privilege = 0;
    }
    else{
      _privilege = value.getInt('privilege');
    }
    if(value.getStringList('listado') == null) {
      _listado = [];
    }
    else{
      _listado = value.getStringList('listado');
    }
  }

  Future<List<dynamic>> getOptions() async{
    await _fetchSharedPreferences();
    _opciones.clear();
    _opciones.add(_checkBox);
    _opciones.add(_user);
    _opciones.add(_privilege);
    _opciones.add(_listado);
    return _opciones;
  }

}