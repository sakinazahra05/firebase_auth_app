import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:firebase_auth_app/features/auth/providers/auth_provider.dart';
import 'package:firebase_auth_app/features/auth/screens/login_screen.dart';

class AppScreen extends ConsumerWidget {

  const AppScreen({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {


    final authState =
    ref.watch(authStateProvider);



    return authState.when(


      data: (user) {


        if(user != null){


          return Scaffold(


            appBar: AppBar(

              title: const Text(
                "Home",
              ),


              actions: [


                IconButton(

                  onPressed: () async {


                    await ref
                        .read(authControllerProvider.notifier)
                        .logout();


                  },


                  icon: const Icon(
                    Icons.logout,
                  ),

                ),


              ],

            ),



            body: const Center(

              child: Text(
                "Welcome User",
                style: TextStyle(
                  fontSize: 22,
                ),
              ),

            ),

          );


        }



        return const LoginScreen();


      },



      loading: () {


        return const Scaffold(

          body: Center(

            child: CircularProgressIndicator(),

          ),

        );


      },



      error: (error, stackTrace){


        return Scaffold(


          body: Center(

            child: Text(
              error.toString(),
            ),

          ),

        );


      },


    );


  }

}