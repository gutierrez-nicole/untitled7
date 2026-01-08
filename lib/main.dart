import 'package:flutter/cupertino.dart';
import 'package:untitled7/homepage.dart';

void main() {
  runApp(CupertinoApp(home: MyApp(), debugShowCheckedModeBanner: false));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  bool hidePassword = true;
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();
  String msg = "";

  void loginProcess() {
    setState(() {
      msg = "";
      Navigator.pushReplacement(
        context,
        CupertinoPageRoute(builder: (context) => Homepage()),
      );
    });
  }

  bool isLogin(String username, String password) {
    if (username == "admin" && password == "nikol123") {
      return true;
    } else {
      return false;
    }
  }

  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 50),
              Row(
                children: [
                  Text(
                    'Facebook',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: CupertinoColors.systemBlue,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              CupertinoTextField(
                prefix: Icon(
                  CupertinoIcons.person,
                  color: CupertinoColors.white,
                ),
                placeholder: 'Email',
                controller: _username,
                padding: EdgeInsetsGeometry.all(12),
              ),
              SizedBox(height: 10),
              CupertinoTextField(
                prefix: Icon(CupertinoIcons.lock, color: CupertinoColors.white),
                obscureText: hidePassword,
                placeholder: 'Password',
                suffix: CupertinoButton(
                  child: hidePassword
                      ? Icon(CupertinoIcons.eye, color: CupertinoColors.white)
                      : Icon(
                    CupertinoIcons.eye_slash,
                    color: CupertinoColors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      hidePassword = !hidePassword;
                    });
                  },
                ),
                controller: _password,
              ),
              CupertinoButton(
                child: Text("Login"),
                onPressed: () {
                  isLogin(_username.text.trim(), _password.text.trim())
                      ? loginProcess()
                      : setState(() {
                    _password.text = "";
                    msg = "Login Failed";
                  });
                },
              ),
              Text(
                msg,
                style: TextStyle(color: CupertinoColors.destructiveRed),
              ),
            ],
          ),
        ),
      ),
    );
  }
}