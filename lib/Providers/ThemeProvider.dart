import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Themeprovider extends ChangeNotifier{
  ThemeMode CurrentThemeMode= ThemeMode.light;


 changeThemeMode(ThemeMode NewThemeMode)
 {
   CurrentThemeMode=NewThemeMode;
   notifyListeners();

 }

}