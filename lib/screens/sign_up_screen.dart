
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_manager_app/screens/login_screen.dart';
import 'package:task_manager_app/utils/app_colors.dart';
import 'package:task_manager_app/widget/ScreenBG.dart';

import '../providers/auth_provider.dart';
import '../utils/urls.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  void onTapSignIn() {
  Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
  }

  final GlobalKey <FormState> formkey  = GlobalKey <FormState> ();
  TextEditingController emailController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  Future <void> signUp() async {
    if (!formkey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    bool isSuccess = await authProvider.signUp(
      email: emailController.text.trim(),
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      mobile: mobileController.text.trim(),
      password: passwordController.text,
    );

    if (isSuccess) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration success! Please sign in.')),
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(authProvider.errorMessage ?? 'Registration failed!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBG(child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Form(
          key: formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 150,
              ),
              Text('Join with us', style: Theme.of(context).textTheme.titleLarge,),
              SizedBox(height: 25,),
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                    hintText: 'Email'
                ),
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Please Enter an Email';
                  }else{
                    return null;
                  }
                },
              ),
              SizedBox(height: 10,),
          
              TextFormField(
                controller: firstNameController,
                decoration: InputDecoration(
                    hintText: 'First name'
                ),
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Please Enter First Name';
                  }else{
                    return null;
                  }
                },
              ),
              SizedBox(height: 10,),
          
              TextFormField(
                controller: lastNameController,
                decoration: InputDecoration(
                    hintText: 'Last name'
                ),
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Please Enter Last Name';
                  }else{
                    return null;
                  }
                },
              ),
              SizedBox(height: 10,),
          
              TextFormField(
                controller: mobileController,
                decoration: InputDecoration(
                    hintText: 'Mobile'
                ),
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Please Enter mobile No.';
                  }else if(value.length != 11){
                    return 'Please Enter correct Mobile Number';
                  }else{
                    return null;
                  }
                },
              ),
              SizedBox(height: 10,),
          
              TextFormField(
                controller: passwordController,
                decoration: InputDecoration(
                    hintText: 'Password'
                ),
                validator: (value){
                  if(value == null || value.isEmpty){
                    return 'Please Enter Password';
                  }else{
                    return null;
                  }
                },
              ),
          
              FilledButton(onPressed: (){
                if (formkey.currentState!.validate()) {
                  signUp();
                }  
              }, child: Icon(Icons.arrow_circle_right_outlined, size: 25,)),
          
              SizedBox(height: 35,),
          
              Center(
                child: Column(
                  children: [
          
                    RichText(text: TextSpan(
                        text: "Already have account? ", style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
                        children: [
                          TextSpan(
                            text: 'Sign in', style: TextStyle(
                              color: AppColors.PColor,
                              fontWeight: FontWeight.bold
                          ),
                            recognizer: TapGestureRecognizer()..onTap = onTapSignIn,
                          )
                        ]
                    ))
                  ],
                ),
              )
          
            ],
          ),
        ),
      )),
    );
  }
}
