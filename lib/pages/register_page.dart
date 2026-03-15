import 'package:flutter/material.dart';
import 'package:foody/services/auth/auth_service.dart';

import '../components/my_button.dart';
import '../components/my_textfield.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? onTap;

  const RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  //text editing controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmpasswordController = TextEditingController();


  //register method
  void register() async {
    final _authService = AuthService();

    if(passwordController.text == confirmpasswordController.text){
      try{
        await _authService.signUpWithEmailPassword(emailController.text, passwordController.text);
      }

      catch(e){
        showDialog(context: context, builder: (context) => AlertDialog(
          title: Text(e.toString()),
        ));
      }
    }

    else{
      showDialog(context: context, builder: (context) => AlertDialog(title: Text("Password doesn't match"),));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            //logo
            Icon(Icons.lock_open_rounded,
              size: 100,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),

            const
            SizedBox(height: 25,),

            //message, app slogan
            Text(
              'Food Delivery App',
              style: TextStyle(
                fontSize: 16.0,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),

            const SizedBox(height: 25.0,),

            //email field
            MyTextField(controller: emailController, hintText: 'Let\'s Enter Your Email' , obscureText: false,),

            const SizedBox(height: 10.0,),

            //password
            MyTextField(controller: passwordController, hintText: 'Password', obscureText: true,),

            const SizedBox(height: 10.0,),

            MyTextField(controller: confirmpasswordController, hintText: 'Confirm Password', obscureText: true,),


            const SizedBox(height: 10.0,),

            //sign Up button
            MyButton(text: 'Sign Up', onTap: register ),

            const SizedBox(height: 25.0,),

            //already have an account
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already a Member?',
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary
                  ),
                ),
                const SizedBox(width: 4.0,),
                GestureDetector(
                  onTap: widget.onTap,
                  child: Text('Login',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary,
                      fontWeight: FontWeight.bold,
                    ),),
                )
              ],
            )

          ],
        ),
      ),
    );
  }
}
