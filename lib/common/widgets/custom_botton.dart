import 'package:flutter/material.dart';
import 'package:flutter_application_1/constent/global_var.dart';

class CustomBotton extends StatelessWidget {
  final String txt;
  final VoidCallback onclik;
  const CustomBotton({super.key, required this.txt, required this.onclik});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onclik,style: ElevatedButton.styleFrom(backgroundColor: Global.secondarycolor,minimumSize: Size(double.infinity, 50),), child: Text(txt),);
  }
}
