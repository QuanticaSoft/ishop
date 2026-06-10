import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ishop/users/authentication/login_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'iShop Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        //colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: FutureBuilder(
        future: Future.delayed(Duration(seconds: 2)),
        builder: (context, snapshot) {
          return LoginScreen();
          // if (snapshot.connectionState == ConnectionState.waiting) {
          //   return Scaffold(
          //     body: Center(
          //       child: CircularProgressIndicator(),
          //     ),
          //   );
          // } else {
          //   return Scaffold(
          //     body: Center(
          //       child: Text("Welcome to iShop Store!"),
          //     ),
          //   );
          // }
        },
      ),
    );
  }
}

