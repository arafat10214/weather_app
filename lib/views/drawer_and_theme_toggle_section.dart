import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/theme_provider.dart';

class DrawerAndThemeToggleSection extends StatelessWidget {
  const DrawerAndThemeToggleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, theme, child) {
        bool isDark = theme.isDarkTheme;
        return Column(
          children: [
            SizedBox(
            height: 25,
        ),
           Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //---------------------- Drawer menu ----------------------
              Container(
                //padding: EdgeInsets.all(5),
                height: 35,
                width: 35,
                decoration: BoxDecoration(
                  color: isDark ? Color(0xff04132B) : Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12, // soft shadow
                      spreadRadius: 0,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),

                    BoxShadow(
                      color: Colors.white12,
                      spreadRadius: 0,
                      blurRadius: 4,
                      offset: Offset(0, 0),
                    ),
                  ],
                ),

                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 3,
                    children: List.generate(2, (index) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          //----------- first row dot -----------------
                          Container(
                            height: 5,
                            width: 5,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white : Colors.black,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 3),
                          //-------------- second row dot --------------
                          Container(
                            height: 5,
                            width: 5,
                            decoration: BoxDecoration(
                              color: isDark ? Colors.white : Colors.black,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      );

                    }),
                  ),
                ),
              ),

              //-===================================== Theme Toggle section ==================
              Container(
                alignment: Alignment.center,
                height: 40,
                width: 120,
                decoration: BoxDecoration(
                  color: isDark ? Color(0xff04132B) : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12, // soft shadow
                      spreadRadius: 0,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),

                    BoxShadow(
                      color: Colors.white12,
                      spreadRadius: 0,
                      blurRadius: 4,
                      offset: Offset(0, 0),
                    ),
                  ],
                  // shape: BoxShape.circle,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    //---------------- light theme mode -------
                    SizedBox(
                      height: 35,
                      width: 35,
                      child: Align(
                        alignment: Alignment.center,
                        child: IconButton(
                          onPressed: theme.themeMode,
                          style: IconButton.styleFrom(
                            padding: EdgeInsets.zero,
                            backgroundColor: isDark
                                ? Colors.transparent
                                : Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          icon: Icon(Icons.sunny, color: Colors.white),
                        ),
                      ),
                    ),

                    //---------------- dark theme mode -------
                    SizedBox(
                      height: 35,
                      width: 35,
                      child: Center(
                        child: IconButton(
                          onPressed: theme.themeMode,
                          style: IconButton.styleFrom(
                            padding: EdgeInsets.zero,
                            backgroundColor: isDark
                                ? Colors.blue
                                : Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17),
                            ),
                          ),
                          icon: Icon(
                            Icons.dark_mode_outlined,
                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ]);
      },
    );
  }
}
