import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:firebase_auth_app/features/auth/providers/auth_provider.dart';
import 'package:firebase_auth_app/features/auth/widgets/auth_widgets.dart';

import 'register_screen.dart';


class RegisterScreen extends ConsumerStatefulWidget {

  const RegisterScreen({super.key});


  @override
  ConsumerState<RegisterScreen> createState() =>
      _RegisterScreenState();

}



class _RegisterScreenState
    extends ConsumerState<RegisterScreen> {


  final txtEmail = TextEditingController();

  final txtPassword = TextEditingController();


  final formKey = GlobalKey<FormState>();



  void register() async {


    if(!formKey.currentState!.validate()){
      return;
    }


    await ref
        .read(authControllerProvider.notifier)
        .register(
      txtEmail.text.trim(),
      txtPassword.text.trim(),
    );



    final state =
    ref.read(authControllerProvider);



    if(!mounted) return;



    if(state.hasError){


      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(
            state.error.toString(),
          ),
        ),

      );


    }else{


      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Account created successfully",
          ),
        ),

      );


      Navigator.pop(context);


    }

  }



  @override
  Widget build(BuildContext context) {


    final authState =
    ref.watch(authControllerProvider);



    return Scaffold(


      appBar: AppBar(
        title: const Text(
          "Register",
        ),
      ),



      body: Padding(

        padding: const EdgeInsets.all(20),


        child: Form(

          key: formKey,


          child: Column(

            mainAxisAlignment:
            MainAxisAlignment.center,


            children: [



              CustomTextField(

                controller: txtEmail,

                hintText: "Email",

                icon: Icons.email,

              ),



              const SizedBox(height:15),



              CustomTextField(

                controller: txtPassword,

                hintText: "Password",

                icon: Icons.lock,

                obscureText: true,

              ),



              const SizedBox(height:25),



              CustomButton(

                text: "Register",

                isLoading:
                authState.isLoading,

                onPressed: register,

              ),


            ],

          ),

        ),

      ),

    );

  }

}