import 'package:flutter/material.dart';
import 'package:task_manager_app/utils/asset_path.dart';
import 'package:flutter_svg/svg.dart';
import '../widget/ScreenBG.dart';
import 'login_screen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      moveToNextScreen();
    });

  }
  Future<void> moveToNextScreen ()async {
   await Future.delayed((Duration(seconds: 5)));
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBG(child: Center(child: Image.asset(AssetPath.logoPNG, width: 270,)),),
      
    );
  }
}

