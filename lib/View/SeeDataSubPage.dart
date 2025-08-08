import 'package:coffe_shop/Controller/DatabaseHelper.dart';
import 'package:coffe_shop/Controller/SharedPreferences.dart';
import 'package:coffe_shop/View/InsertDataSubPage.dart';
import 'package:coffe_shop/assets/colors/DarkModeColors.dart';
import 'package:flutter/material.dart';
class SeeDataSubPage extends StatefulWidget{
  const SeeDataSubPage({super.key});

  @override
  SeeData createState() => SeeData();

}

class SeeData extends State<SeeDataSubPage>{
  List<Map> listado = [];
  bool _checkBox = false;


  Future<void> _darkModeCheck() async {
    final modes = await CheckSharedPreferences().getOptions();
    _checkBox = modes[0];
    setState(() {
      
    });
  }

  Future<void> _fetchDatabase() async {
    listado = await DatabaseHelper().getData();
    setState((){
      
    });
  }

  @override
  void initState(){
    super.initState();
    _darkModeCheck();
    _fetchDatabase();

    
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: (_checkBox)? DarkModeColors.brown : null,
      appBar: AppBar(
        backgroundColor: (_checkBox)? DarkModeColors.lightBrown : null,
        title: const Text("Tabla de datos"),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          showBottomBorder: true,
          dividerThickness: 0,
          dataTextStyle: TextStyle(color: (_checkBox)? DarkModeColors.lightBrown2 : null),
          headingTextStyle: TextStyle(color: (_checkBox)? DarkModeColors.lightBrown2 : null),
          columns: const [
            DataColumn(label: Text("id")),
            DataColumn(label: Text("Titulo")),
            DataColumn(label: Text("Subtitulo")),
            DataColumn(label: Text("Descripcion")),
            DataColumn(label: Text("Precio")),
            DataColumn(label: Text("Calificacion")),
            DataColumn(label: Text("Eliminar/Editar"))
      
          ],
          rows: listado.map((data){
            return DataRow(
              cells: <DataCell>[
                DataCell(Text(data['id'].toString())),
                DataCell(Text(data['title'].toString())),
                DataCell(Text(data['subtitle'].toString())),
                DataCell(Text(data['description'].toString())),
                DataCell(Text(data['price'].toString())),
                DataCell(Text(data['rate'].toString())),
                DataCell(
                  Row(
                    children: [
                      IconButton(
                        onPressed: (){
                          DatabaseHelper().deleteData(data['id']).then((value) {
                            ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Se Elimino ($value) fila(s)')),
                            );
                            _fetchDatabase();
                          });
                          
                        }, 
                        icon: const Icon(Icons.remove_circle, color: Color.fromARGB(255, 182, 50, 41),)),
                      IconButton(
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context) => InsertDataSubPage(modify: data),));
                        }, 
                        icon: const Icon(Icons.edit_square), color: Colors.lightBlue,)
                    ],
                  )
                )
              ]
            );
          }).toList(),
        ),
      ),
    );
  }
  
}