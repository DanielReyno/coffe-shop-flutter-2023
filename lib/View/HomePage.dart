import 'package:coffe_shop/Controller/DatabaseHelper.dart';
import 'package:coffe_shop/Controller/SharedPreferences.dart';
import 'package:coffe_shop/Model/CardModel.dart';
import 'package:coffe_shop/assets/colors/DarkModeColors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});

  @override
  Home createState() => Home();
}

class Home extends State<HomePage>{

  List<Map> listado = [];
  List<Map> listadoNonSorted = [];
  bool? _checkBox = false;
  bool isReady = false;
  final lista = List<String>;

  Future<void> _darkModeCheck() async{
    final modes = await CheckSharedPreferences().getOptions();
    _checkBox = modes[0];
    setState(() {
      
    });
  }

  Future<void> _fetchDatabase() async {
    listado = await DatabaseHelper().getTop5Data();
    listadoNonSorted = await DatabaseHelper().getData();
    
    setState(() {
      isReady = true;
    });
  }

  @override
  void initState(){
    _fetchDatabase();
    _darkModeCheck();
    super.initState();
    
    
  }

  @override
  Widget build(BuildContext context) {
    if(isReady){
      print("La aplicacion esta lista para usarse");
      return SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: [
                  CardModel(dataset: listado[0], mode: "expanded",),
                  const SizedBox(width: 8,),
                  CardModel(dataset: listado[1], mode: "expanded",),
                  const SizedBox(width: 8,),
                  CardModel(dataset: listado[2], mode: "expanded",),
                  const SizedBox(width: 8,),
                  CardModel(dataset: listado[3], mode: "expanded",),
                  const SizedBox(width: 8,),
                  CardModel(dataset: listado[4], mode: "expanded",),
                ],),
              ),
              const Divider(indent: 30, endIndent: 30,),
              SizedBox(
                height: 175,
                child: GridView.builder(gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8),
                  itemCount: listadoNonSorted.length,
                 itemBuilder: (context, index){
                  return CardModel(dataset: listadoNonSorted[index], mode: "compact");
                 }),
              ),
              const Divider(indent: 30, endIndent: 30),
              Card(
                color: (_checkBox!)? DarkModeColors.lightBrown : null,
                child: Column(
                    children: [
                      //Image.file(File("/data/user/0/com.example.coffe_shop/cache/e0d34420-fcb9-4d7b-a90b-609d8b601aff/1000000044.jpg")),
                      Image.network("https://image.slidesdocs.com/responsive-images/background/coffee-hot-drink-powerpoint-background_d63ec3fe1a__960_540.jpg"),
                      ListTile(
                        title: const Text("Personalizar", style: TextStyle(color: Colors.black),),
                        subtitle: const Text("Crea tu propio cafe", style: TextStyle(color: Colors.black),),
                        trailing: ElevatedButton(
                          onPressed: (){}, 
                          style: ButtonStyle(
                            foregroundColor: MaterialStatePropertyAll(DarkModeColors.lightBrown2),
                            backgroundColor: MaterialStatePropertyAll(
                              (_checkBox!)? DarkModeColors.brown : null
                            )
                          ),
                          child: const Text("Crear")),)
                    ],
                  ),),
              
            ].animate(interval: .100.seconds).slideX(curve: Curves.decelerate).fadeIn(),
          ),
      ); 
    }
    else{
      print("Cargando recursos");
      return const CircularProgressIndicator();
    }
  }
  
}