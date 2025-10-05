import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../components/my_button.dart';
import '../components/my_text_field.dart';
import '../cubits/auth_cubit.dart';

class RegisterPage extends StatefulWidget {
  final void Function()? togglePages;
  const RegisterPage({super.key, this.togglePages});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  //text controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final cfpasswordColtroller = TextEditingController();

  //register button pressed
  void register() {
    //prepare email & password
    final String name = nameController.text.trim();
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();
    final String cfpassword = cfpasswordColtroller.text.trim();

    //auth cubit
    final authCubit = context.read<AuthCubit>();

    //register
    if (name.isNotEmpty &&
        email.isNotEmpty &&
        password.isNotEmpty &&
        cfpassword.isNotEmpty) {
      if (password == cfpassword) {
        authCubit.register(email, password, name);
      } else {
        //show password not match error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Password do not match"),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } else {
      //show some field are missing error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please enter all the fields"),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    cfpasswordColtroller.dispose();
    super.dispose();
  }

  //UI Build
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Icon
                Icon(
                  Icons.lock_open_rounded,
                  size: 80,
                  color: Theme.of(context).colorScheme.primary,
                ),
                SizedBox(height: 50),
                //welcome back
                Text(
                  "Let's create an account for you.",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                SizedBox(height: 20),

                //name textfileld
                MyTextField(
                  controller: nameController,
                  hintText: "name",
                  obscureText: false,
                ),
                SizedBox(height: 10),

                //email textfield
                MyTextField(
                  controller: emailController,
                  hintText: "Email",
                  obscureText: false,
                ),
                SizedBox(height: 10),

                //password textfield
                MyTextField(
                  controller: passwordController,
                  hintText: "Password",
                  obscureText: true,
                ),
                SizedBox(height: 10),

                //confirm password textfield
                MyTextField(
                  controller: cfpasswordColtroller,
                  hintText: "Confirm Password",
                  obscureText: true,
                ),
                SizedBox(height: 25),

                //register button
                MyButton(
                  onTap: register, 
                  text: "Register"),
                SizedBox(height: 50),

                //have an account, login now
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    GestureDetector(
                      onTap: widget.togglePages,
                      child: Text(
                        "Login now",
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.inversePrimary,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
