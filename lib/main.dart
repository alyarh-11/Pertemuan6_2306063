import 'package:flutter/material.dart';
import 'HomePage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  //super key
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LoginPage(),
   );
  }
}

class LoginPage extends StatefulWidget{
 const LoginPage({super.key});

 @override  

 _LoginPageState createState() => _LoginPageState();
}

 class _LoginPageState extends State<LoginPage> {
  //global key
  final _fromKey = GlobalKey<FormState>();
  //membuat controler
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController PasswordController = TextEditingController();

  //FUNCTION LOGIN
  void login(){
    if (_fromKey.currentState!.validate()){
      String username = usernameController.text;
      

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(username: username),
        ),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Halaman Login',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: .bold
        ),
        ),
          backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _fromKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder()
                ),
                controller: usernameController,
                validator: (value) {
                  //kondisi satu
                  if (value == null || value.isEmpty){
                    return "Username tidak boleh kosong";
                  }
                  if (value.length < 4) {
                    return "Username tidak boleh kurang dari 4 karakter";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16,),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder()
                ),
                controller: PasswordController,
                validator: (value) {
                  //kondisi satu
                  if (value == null || value.isEmpty){
                    return "Password tidak boleh kosong";
                  }
                   if (value.length < 4) {
                    return "Password tidak boleh kurang dari 4 karakter";
                  }
                  return null;
                },
              ),
              ElevatedButton(
                onPressed: login,
                child: Text("Masuk"),
                )
            ],
          ),
        ),
      ),
    );

  }
}


