
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

extension BuildContextExtention on BuildContext{

  Color get SecondaryColor=> Theme.of(this).colorScheme.secondary;

  Color get PrimaryColor=> Theme.of(this).colorScheme.primary;

  TextTheme get textTheme=> Theme.of(this).textTheme;

}