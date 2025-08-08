import 'package:coffe_shop/Controller/DatabaseHelper.dart';
import 'package:coffe_shop/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget{
  const Login({super.key});
  
  @override
  LoginPage createState() => LoginPage();
}

class LoginPage extends State<Login> {
final _loginFormKey = GlobalKey<FormState>();
final user = TextEditingController();
final pass = TextEditingController();
bool _checkBox = false;


Future<void> _setUsersCredentials(String usuario, int privilegios) async {
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('user', usuario);
  prefs.setInt('privilege', privilegios);
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ClipPath(
              clipper: CurveClipper(),
              child: Container(
                transformAlignment: Alignment.center,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color.fromARGB(255, 139, 123, 93),Colors.brown]),
                ),
                
                height: 400,
                child: const Center(
                  child: Text("Coffe Shop", style: TextStyle(color: Colors.white, fontSize: 50),)
                ),
              ),
            ).animate().slideY(curve: Curves.decelerate,),
            Container(
              padding: const EdgeInsets.all(30),
              color: null,
              child: Form(
                key: _loginFormKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: user,
                      decoration: const InputDecoration(label: Text("Username")),
                      validator: (value) {
                        if(value == null || value.isEmpty){
                          return "Introduzca el usuario";
                        }
                        return null;
                      },
                      ),
                    const SizedBox(height: 10,),
                    TextFormField(
                      controller: pass,
                      decoration: const InputDecoration(label: Text("Password")),
                      validator: (value) {
                        if(value == null || value.isEmpty){
                          return "Introduzca la contraseña";
                        }
                        return null;
                      },),
                    const SizedBox(height: 10,),
                    CheckboxListTile(
                      title: const Text("Mantener sesion abierta"),
                      value: _checkBox, 
                      onChanged: (value){
                        setState(() {
                          _checkBox = value!;
                        });
                      }),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                              fixedSize: const Size.fromHeight(60)
                            ),
                            onPressed: (){
                              if(_loginFormKey.currentState!.validate()){
                                DatabaseHelper().confirmUserLogin(user.text, pass.text).then((value){
                                  if(value == null){
                                    ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Las credenciales son incorrectas')),
                                    );
                                  }
                                  else{
                                    _setUsersCredentials(value[0]['username'].toString(), value[0]['admin_level']);
                                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (builder) => const MainApp()));
                                  }
                                });
                                
                              }
                              else{
                                
                              }
                              
                            }, 
                            child: const Text("Login")),
                        ),
                      ],
                    ),
                    
                  ],
                ),
              ),
            ).animate().slideY(curve: Curves.decelerate, begin:  1, end: 0, duration: const Duration(milliseconds: 500)).fade().scaleX()
          ]
        ),
      )
    );
  }
  
}

class CurveClipper extends CustomClipper<Path> {

  @override
  Path getClip(Size size) {

    var path = Path();
    var altitude = 80;
    path.lineTo(0, size.height - altitude);
    path.quadraticBezierTo(size.width*0.5, size.height, size.width, size.height - altitude);
    path.lineTo(size.width, 0);

    path.close();



    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

