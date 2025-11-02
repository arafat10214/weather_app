import 'package:flutter/cupertino.dart';

class ThemeProvider extends ChangeNotifier{

  bool isDarkTheme = true;

  //--------------- theme change method -------
  bool themeMode(){
    isDarkTheme = !isDarkTheme;
    notifyListeners();
    return isDarkTheme;
  }

}