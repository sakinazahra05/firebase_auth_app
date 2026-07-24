import 'package:flutter/material.dart';


class CustomTextField extends StatelessWidget {

  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final bool obscureText;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.icon,
    this.obscureText = false,
  });


  @override
  Widget build(BuildContext context) {

    return TextFormField(

      controller: controller,

      obscureText: obscureText,

      validator: (value){

        if(value == null || value.isEmpty){
          return "$hintText is required";
        }

        if(hintText == "Password" &&
            value.length < 6){

          return "Password must be at least 6 characters";
        }

        return null;
      },


      decoration: InputDecoration(

        hintText: hintText,

        prefixIcon: Icon(icon),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),

      ),

    );
  }
}



class CustomButton extends StatelessWidget {


  final String text;
  final VoidCallback onPressed;
  final bool isLoading;


  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });



  @override
  Widget build(BuildContext context) {


    return SizedBox(

      width: double.infinity,

      height: 50,


      child: ElevatedButton(

        onPressed: isLoading ? null : onPressed,


        child: isLoading

            ? const CircularProgressIndicator()

            : Text(text),

      ),
    );
  }
}