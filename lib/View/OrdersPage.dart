import 'package:coffe_shop/Controller/DatabaseHelper.dart';
import 'package:coffe_shop/Controller/SharedPreferences.dart';
import 'package:coffe_shop/assets/colors/DarkModeColors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OrdersPage extends StatefulWidget{
  const OrdersPage({super.key});
  
  @override
  Orders createState() => Orders();
}

class Orders extends State<OrdersPage>{
  List<Map> _listado = [];
  bool _checkBox = false;


  Future<void> _fetchCheckBox() async { 
    final modes = await CheckSharedPreferences().getOptions();
    _checkBox = modes[0];
    setState(() {
      
    });
  }

  Future<void> _fetchDatabase() async {
    _listado = await DatabaseHelper().getOrdersData();
    setState(() {
      
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchDatabase();
    _fetchCheckBox();
  }


  @override
  Widget build(BuildContext context) {
    
    return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          showBottomBorder: true,
          dividerThickness: 0,
          dataTextStyle: TextStyle(color: (_checkBox)? DarkModeColors.lightBrown2 : null),
          headingTextStyle: TextStyle(color: (_checkBox)? DarkModeColors.lightBrown2 : null),
          columns: const [
            DataColumn(label: Text("id")),
            DataColumn(label: Text("Usuario")),
            DataColumn(label: Text("Orden")),
            DataColumn(label: Text("Monto total")),
          ],
          rows: _listado.map((data){
            return DataRow(
              cells: <DataCell>[
                DataCell(Text(data['id'].toString())),
                DataCell(Text(data['user'].toString())),
                DataCell(Text(data['order'].toString())),
                DataCell(Text(data['total_amount'].toString())),
              ]
            );
          }).toList(),
        ),
      );
  }
  
}