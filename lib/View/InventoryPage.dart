import 'package:coffe_shop/View/SeeDataSubPage.dart';
import 'package:coffe_shop/View/insertDataSubPage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class InventoryPage extends StatefulWidget{
  const InventoryPage({super.key});


  @override
  CRUDPage createState() => CRUDPage();
}

class CRUDPage extends State<InventoryPage>{
  @override
  Widget build(BuildContext context) {
    
    return Column(
      children: [
        Card(
          color: const Color.fromARGB(255, 244, 135, 113),
          child: InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const InsertDataSubPage(),)),
            child: const Column(
              children: [
                SizedBox(height: 10,),
                Icon(Icons.edit, size: 100, color: Colors.white,),
                ListTile(
                  title: Text("Gestionar Inventario", style: TextStyle(color: Colors.white),),
                  subtitle: Text("Insertar productos nuevos al inventario", style: TextStyle(color: Colors.white),),
                )
              ],
            ),
          ),
        ),
        Card(
          color: const Color.fromARGB(255, 127, 193, 125),
          child: InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SeeDataSubPage(),)),
            child: const Column(
              children: [
                SizedBox(height: 10,),
                Icon(Icons.visibility_rounded, size: 100, color: Colors.white),
                ListTile(
                  title: Text("Ver el inventario", style: TextStyle(color: Colors.white),),
                  subtitle: Text("Insertar productos nuevos al inventario", style: TextStyle(color: Colors.white),),
                )
              ],
            ),
          ),
        ),
        Card(
          color: const Color.fromARGB(255, 19, 185, 235),
          child: InkWell(
            onTap: () => print("Presionado 3"),
            child: const Column(
              children: [
                SizedBox(height: 10,),
                Icon(Icons.supervised_user_circle, size: 100, color: Colors.white,),
                ListTile(
                  title: Text("Gestionar Usuarios", style: TextStyle(color: Colors.white),),
                  subtitle: Text("Agregar o eliminar usuarios de la base de datos", style: TextStyle(color: Colors.white),),
                )
              ],
            ),
          ),
        )
      ].animate(interval: .100.seconds).slideX(curve: Curves.decelerate, begin: 1, end: 0).fade().flip(),
    );
  }
  
}