


import 'package:coffe_shop/Controller/DatabaseHelper.dart';
import 'package:coffe_shop/Controller/SharedPreferences.dart';


class ListAdapter {
  final DatabaseHelper _dbhelper = DatabaseHelper();
  List<String>? _listado;
  List<Map> _data = [];
  final List<Map> _adapt = [];
  
 
  Future<List<String>?> _obtenerLista() async {
    final modes = await CheckSharedPreferences().getOptions();
    return await modes[3];
  }

  Future<List<Map>> _obtenerBaseDatos() async {
    return await _dbhelper.getData();
  }

  Future<List<Map>> adapter() async{
    await _obtenerLista().then((value) => _listado = value);
    await _obtenerBaseDatos().then((value) => _data = value);
    for(int x = 0; x < _listado!.length; x++){
      for(int y = 0; y < _data.length; y++){
        if(_listado?[x] == _data[y]['title']){
          _adapt.add(_data[y]);
          break;
        }
      }
    }
    return _adapt;
  }
}