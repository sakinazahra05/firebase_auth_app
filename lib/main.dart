import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'firebase_options.dart';
import 'features/auth/screens/app_screen.dart';


void main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );


  runApp(
    const ProviderScope(
      child: FirebaseApp(),
    ),
  );

}



class FirebaseApp extends StatelessWidget {

  const FirebaseApp({super.key});


  @override
  Widget build(BuildContext context) {


    return MaterialApp(

      debugShowCheckedModeBanner: false,


      title: "Firebase Auth App",


      theme: ThemeData(

        useMaterial3: true,

        colorSchemeSeed: Colors.blue,

      ),


      home: const AppScreen(),

    );

  }

}