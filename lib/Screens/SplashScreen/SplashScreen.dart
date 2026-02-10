import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Providers/ThemeProvider.dart';
import '../../utilites/AppAssets.dart';
import '../Navigator/NavigationScreen.dart';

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
 Future.delayed(Duration(seconds: 2),(){
   Navigator.push(context, MaterialPageRoute(builder: (context)=>NavigationScreen()));

 });
  }


  @override
  Widget build(BuildContext context) {
    Themeprovider themeProvider=Provider.of(context);
    return Scaffold(

      body: Center(child: Image.asset(themeProvider.CurrentThemeMode==ThemeMode.light?AppAssets.darkLogo: AppAssets.whiteLogo,width: 300,)),
    );
  }
}
