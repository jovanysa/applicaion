import 'package:flutter/material.dart';
import 'package:flutter_application_1/common/widgets/custom_botton.dart';
import 'package:flutter_application_1/common/widgets/custom_textfield.dart';
import 'package:flutter_application_1/constent/global_var.dart';
enum Auth{
  signin,
  signup,
}
class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
static const String routeName = '/auth_screen';
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  Auth _auth = Auth.signup;
  final _signUpFormKey = GlobalKey<FormState>();
  final _signInFormKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
backgroundColor: Global.graybackground,
body: SafeArea(child: Padding(
  padding: const EdgeInsets.all(8.0),
  child: SingleChildScrollView(
    child: Column(
      children: [
        Text('Hello', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),),
        ListTile(
          tileColor: _auth == Auth.signup ? Global.backgroundcolor : Global.graybackground,
          title: Text('Sign up',style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),), leading: Radio(
          activeColor: Global.secondarycolor,
          value: Auth.signup,groupValue: _auth,onChanged: (Auth? value) => setState(() => _auth = value!),),),
     if(_auth == Auth.signup)
     Container(
      color: Global.backgroundcolor,
      padding: const EdgeInsets.all(8.0),
       child: Form(key: _signUpFormKey,child: Column(
        children: [
          CustomTextfield(controller: _nameController, hintText: 'name',),
    
          CustomTextfield(controller: _emailController, hintText: 'Email',), 
          CustomTextfield(controller: _passwordController, hintText: 'password',),
          CustomBotton(txt: 'Sign up', onclik: (){}),
        ],
       ),),
     ),
        ListTile(
          tileColor: _auth == Auth.signin ? Global.backgroundcolor : Global.graybackground,
          title: Text('Sign in',style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),), leading: Radio
        
        (activeColor: Global.secondarycolor,value: Auth.signin,groupValue: _auth,onChanged: (Auth? value) => setState(() => _auth = value!),),
        
        ),
        if(_auth == Auth.signin)
    Container(
      color: Global.backgroundcolor,
      padding: const EdgeInsets.all(8.0),
       child: Form(key: _signInFormKey,child: Column(
        children: [
          CustomTextfield(controller: _emailController, hintText: 'Email',),
    
          CustomTextfield(controller: _passwordController, hintText: 'password',),
          CustomBotton(txt: 'Sign in', onclik: (){}),
        ],
       ),),
     ),
      ],
    ),
  ),
),),
    );
  }
}



