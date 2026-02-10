import 'package:flutter/material.dart';
import 'package:news_project/utilites/AppColors.dart';
import 'package:news_project/utilites/AppTextStyles.dart';
import 'package:news_project/utilites/AppTheme.dart';
import 'package:provider/provider.dart';

import 'Providers/ThemeProvider.dart';
import 'Screens/Navigator/NavigationScreen.dart';
import 'Screens/SplashScreen/SplashScreen.dart';

void main() {
  runApp(
      ChangeNotifierProvider(create: (_)=>Themeprovider(),child:const MyApp() ,));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    Themeprovider themeprovider=Provider.of(context);
    return MaterialApp(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeprovider.CurrentThemeMode,
home:NavigationScreen(),
    );
  }
}
