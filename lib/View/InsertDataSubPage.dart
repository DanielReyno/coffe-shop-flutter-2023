
import 'package:coffe_shop/Controller/DatabaseHelper.dart';
import 'package:coffe_shop/Controller/PhotoPicker.dart';
import 'package:coffe_shop/Controller/SharedPreferences.dart';
import 'package:coffe_shop/View/SeeDataSubPage.dart';
import 'package:coffe_shop/assets/colors/DarkModeColors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
class InsertDataSubPage extends StatefulWidget{
  const InsertDataSubPage({super.key, this.modify});

  final Map<dynamic, dynamic>? modify;

  @override
  // ignore: no_logic_in_create_state
  InsertData createState() => InsertData(modify: modify);
}

class InsertData extends State<InsertDataSubPage>{
  InsertData({required this.modify});

  Map<dynamic, dynamic>? modify;


  final imagepicker = PhotoPicker();
  final dbhelper = DatabaseHelper();
  final _formKey = GlobalKey<FormState>();
  var title = TextEditingController();
  var subtitle = TextEditingController();
  var description = TextEditingController();
  var price = TextEditingController();
  var rate = TextEditingController();
  //XFile image = XFile("/data/user/0/com.example.coffe_shop/cache/33acf5e7-db86-409d-9625-dfa14dc91a8b/1000000042.png");
  String imgPath = "https://static.vecteezy.com/system/resources/previews/011/002/040/original/select-image-glyph-blue-and-black-icon-vector.jpg";
  var img = null;
  var modifyState = false;
  bool _checkBox = false;


  Future<void> _darkModeCheck() async {
    final modes = await CheckSharedPreferences().getOptions();
    _checkBox = modes[0];
    setState(() {
      
    });
  }


  @override
  void initState() {
    super.initState();
    _darkModeCheck();
    setState(() {
      title = (modify == null) ? TextEditingController() : TextEditingController(text: modify!['title']);
      subtitle = (modify == null) ? TextEditingController() : TextEditingController(text: modify!['subtitle']);
      description = (modify == null) ? TextEditingController() : TextEditingController(text: modify!['description']);
      price = (modify == null) ? TextEditingController() : TextEditingController(text: modify!['price'].toString());
      rate = (modify == null) ? TextEditingController() : TextEditingController(text: modify!['rate'].toString());
      img = (modify == null) ? img : modify!['image'];
      modifyState = (modify == null) ? false : true;
    });
    
  }
  
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: (_checkBox)? DarkModeColors.brown : null,
      appBar: AppBar(
        backgroundColor: (_checkBox)? DarkModeColors.lightBrown : null,
        title: const Text("Insertar Datos"),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.fromLTRB(25, 0, 25, 0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 20,),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 250,
                        child: InkWell(
                          onTap: (){
                            imagepicker.openPicker().then((value) {
                              setState(() {
                                img = value[1];
                              });
                            });
                          },
                          child: (img == null) ? Image.network(imgPath) : Image.memory(img),
                        )
                      ),
                    ),
                  ],
                ),
        
                const SizedBox(height: 20,),
                TextFormField(
                  controller: title,
                  style: TextStyle(color: (_checkBox)? Colors.white : null),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return 'Instroduzca un valor';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    label: Text("Producto", 
                      style: TextStyle(
                        color: (_checkBox)? DarkModeColors.lightBrown2 : null),)
                ),),
        
                const SizedBox(height: 10,),
                TextFormField(
                  controller: subtitle,
                  style: TextStyle(color: (_checkBox)? Colors.white : null),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return 'Introduzca un valor';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    label: Text('Subtitulo',
                     style: TextStyle(
                      color: (_checkBox)? DarkModeColors.lightBrown2 : null
                     ),)
                  ),
                ),
        
                const SizedBox(height: 10,),
                TextFormField(
                  controller: description,
                  style: TextStyle(color: (_checkBox)? Colors.white : null),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return 'Instroduzca un valor';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    label: Text('Descripcion', 
                      style: TextStyle(
                        color: (_checkBox)? DarkModeColors.lightBrown2 : null
                      ),)
                  ),
                ),
        
                const SizedBox(height: 10,),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(  
                        controller: price,
                        style: TextStyle(color: (_checkBox)? Colors.white : null),
                        validator: (value) {
                          if(value == null || value.isEmpty){
                            return 'Instroduzca un valor';
                          }
                          return null;
                        }, 
                        decoration: InputDecoration(
                          border: const OutlineInputBorder(),
                          label: Text("Precio", 
                            style: TextStyle(
                              color: (_checkBox)? DarkModeColors.lightBrown2 : null
                            ),),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10,),
                    Expanded(
                      child: TextFormField(
                        style: TextStyle(color: (_checkBox)? Colors.white : null),
                        controller: rate,
                      validator: (value) {
                          if(value == null || value.isEmpty){
                            return 'Instroduzca un valor';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: const OutlineInputBorder(),
                          label: Text('Calificacion', 
                            style: TextStyle(
                              color: (_checkBox)? DarkModeColors.lightBrown2 : null
                            ),)
                        ),
                      ),
                    )
                    
                  ],
                ),
                const SizedBox(height: 10,),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: ((modifyState == false) ? addButtonLogic : null),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.green,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
                          fixedSize: const Size.fromHeight(60)
                        ),
                        child: const Text("Insertar los datos"),),
                    ),
                  ],
                ),
                const SizedBox(height: 10,),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: ((modifyState != false) ? modifyButtonLogic : null), 
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.0)),
                          fixedSize: const Size.fromHeight(60)
                        ),
                        child: const Text("Modificar datos"),),
                    ),
                  ],
                )
              ],
            )),
        ),
      ),
    );
  }



  void addButtonLogic(){
    if(img != null){
      if(_formKey.currentState!.validate()){
      dbhelper.addData(
        title.text, 
        subtitle.text, 
        description.text, 
        double.parse(price.text), 
        int.parse(rate.text), 
        img
        ).then((value) {
          if(value > 0){
            ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Se inserto ($value) fila(s)')),
            );
            Navigator.pop(context);
          }
        });
      }
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Select an image by clicking on the image icon')),
      );
      print("Image is set to null, please select an image");
    }
  }

  void modifyButtonLogic(){
    if(img != null){
      if(_formKey.currentState!.validate()){
      dbhelper.updateData(
        modify!['id'],
        title.text, 
        subtitle.text, 
        description.text, 
        double.parse(price.text), 
        int.parse(rate.text), 
        img
        ).then((value) {
          if(value > 0){
            ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Se modifico ($value) fila(s)')),
            );
            Navigator.pop(context);
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (builder) => const SeeDataSubPage()));
          }
        });
      }
    }
    else{
      ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Select an image by clicking on the image icon')),
      );
      print("Image is set to null, please select an image");
    }
  }
}