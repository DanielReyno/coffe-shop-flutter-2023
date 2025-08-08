
import 'package:coffe_shop/Controller/CartStorage.dart';
import 'package:coffe_shop/Controller/DatabaseHelper.dart';
import 'package:coffe_shop/Controller/ListAdapter.dart';
import 'package:coffe_shop/Controller/SharedPreferences.dart';
import 'package:coffe_shop/assets/colors/DarkModeColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  Cart createState() => Cart();
}

class Cart extends State<CartPage> {
  List<Map> items = [];
  List<String> listes = [];
  CartStorage storage = CartStorage();
  bool _checkBox = false;
  String user = "";
  
  Future<void> _fetchListesList() async{
    final modes = await CheckSharedPreferences().getOptions();
    _checkBox = modes[0];
    user = modes[1];
    listes = modes[3];
    
    setState(() {
      
    });
  }

  Future<void> _updateList() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('listado', listes);
  }

  Future<void> _fetchItemsList() async {
    items = await ListAdapter().adapter();
    setState(() {
      
    });
  }


  double _calcularTotal() {
    final size = items.length;
    double _totalAmount = 0;
    for(int x = 0; x < size; x++){
      _totalAmount =  _totalAmount  + items[x]['price'];
    }
    return _totalAmount;
  }

  @override
  void initState() {
    super.initState();
    _fetchItemsList();
    _fetchListesList();

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: (_checkBox)? DarkModeColors.brown : null,
      appBar: AppBar(
        backgroundColor: (_checkBox)? DarkModeColors.lightBrown : null,
        title: const Text("Carrito"),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index){
        return ListTile(
          leading: Text('1', style: TextStyle(color: (_checkBox)? Colors.white : null),),
          title: Text(items[index]['title'], 
            style: TextStyle(color: (_checkBox)? Colors.white : null),),
          subtitle: Text(items[index]['price'].toString(),
            style: TextStyle(color: (_checkBox)? Colors.white : null),),
          trailing: IconButton(
            onPressed: (){
              listes.removeAt(index);
              _updateList();
              _fetchItemsList();
            }, 
            icon: const Icon(Icons.remove_circle, color: Color.fromARGB(255, 187, 51, 41)   ,)),
        );
      }),
      bottomNavigationBar: BottomAppBar(
        color: DarkModeColors.lightBrown,
        child: ListTile(
          title: const Text('Total'),
          subtitle: Text("${_calcularTotal().toString()} USD", style: const TextStyle(color: Colors.white),),
          trailing: ElevatedButton(
            style: ButtonStyle(
              backgroundColor: MaterialStatePropertyAll(DarkModeColors.brown),
              foregroundColor: MaterialStatePropertyAll(DarkModeColors.lightBrown2)
            ),
            onPressed: (){  
              String cadena = "";
              for(int x = 0; x < items.length; x++){
                cadena = "$cadena ${listes[x]},";
              }
              DatabaseHelper().addOrder(user, cadena, _calcularTotal());
              setState(() {
                
              });
            }, 
            child: const Text('Confirmar el pedido'),),
        )
      ),
    );
  }
  
}