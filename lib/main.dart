

import 'package:coffe_shop/Controller/SharedPreferences.dart';
import 'package:coffe_shop/View/CartSubPage.dart';
import 'package:coffe_shop/View/HomePage.dart';
import 'package:coffe_shop/View/InventoryPage.dart';
import 'package:coffe_shop/View/Login.dart';
import 'package:coffe_shop/View/OrdersPage.dart';
import 'package:coffe_shop/assets/colors/DarkModeColors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MaterialApp(home: Login(),));
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  MainPage createState() => MainPage();
  
}

class MainPage extends State<MainApp> {
  int seleccion = 0;
  bool? _checkBox = false;
  String? usuario = "";
  int? privilegios = 0;

  final lista = const [HomePage(), OrdersPage(), InventoryPage()];

  Future<void> _fetchSharedPreference() async {
    final modes = await CheckSharedPreferences().getOptions();
    _checkBox = modes[0];
    usuario = modes[1];
    privilegios = modes[2];
    setState(() {
      
    });
  }

  Future<void> _setSharedPreference(bool? value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', value!);
  }

  cambiarPagina(int index){
    setState(() {
      seleccion = index;
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchSharedPreference();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: (_checkBox!)? DarkModeColors.brown : null,
        appBar: AppBar(
          iconTheme: IconThemeData(color: (_checkBox!)? DarkModeColors.lightBrown2 : null),
          backgroundColor: (_checkBox!? DarkModeColors.brown : null),
          //leading: IconButton(onPressed: (){}, icon: const Icon(Icons.more_vert)),
          title: Animate(
            effects: const [FadeEffect(), SlideEffect()],
            child: Text(
              "Coffe Shop", 
              style: TextStyle(
                color: (_checkBox!)? DarkModeColors.lightBrown2 : null,
                fontFamily: 'Raleway'
                ),),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              color: (_checkBox!)? DarkModeColors.lightBrown2 : null,
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => const CartPage()));
            }, 
            icon: const Icon(Icons.shopping_cart))],),
        body: lista[seleccion],
        bottomNavigationBar: BottomNavigationBar(items: const [
          BottomNavigationBarItem(icon: Icon(Icons.coffee_outlined,), label: "Principal",),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Reservas"),
          BottomNavigationBarItem(icon: Icon(Icons.note_add_outlined), label: "Inventario")
        ],
        currentIndex: seleccion,
        onTap: cambiarPagina,
        fixedColor: Colors.amber,
        backgroundColor: (_checkBox!)? DarkModeColors.lightBrown : null,
        ),

        drawer: Drawer(
          backgroundColor: (_checkBox!)? DarkModeColors.lightBrown : null,
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(
                decoration: BoxDecoration(
                  color: DarkModeColors.lightBrown2,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Configuración',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                      ),
                    ),
                    const SizedBox(height: 50,),
                    Text("user: $usuario"),
                    Text("access level: $privilegios")
                  ],
                ),
              ),
              CheckboxListTile(
                title: const Text("Modo Oscuro"),
                controlAffinity: ListTileControlAffinity.trailing,
                value: _checkBox, 
                onChanged: (value){
                  _setSharedPreference(value);
                  setState(() {
                    _checkBox = value;
                    
                  });
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (builder) => const MainApp()));
                }
                ),
              const Divider(),
              const ListTile(
                title: Text("Mostrar creditos"),
              ),
              ListTile(
                title: const Text('Cerrar sesion', style: TextStyle(color: Colors.red),),
                onTap: () {
                  // Aquí puedes implementar la lógica cuando se selecciona la opción 2
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (builder) => const Login())); // Cierra el drawer
                },
              ),
              // Añade más ListTiles según sea necesario para más opciones
            ],
          ),
      ),
      );
  }
}
