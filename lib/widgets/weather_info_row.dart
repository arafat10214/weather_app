import 'package:flutter/material.dart';

class WeatherInfoRow extends StatelessWidget {
  final double tempC;
  final double windKPH;
  final int humidity;

  const WeatherInfoRow({
    super.key,
    required this.tempC,
    required this.windKPH,
    required this.humidity,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        //-================================= Temperature ========================
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //--------------------- title -----------------
            Text(
              "Temp",
              style: textTheme.titleSmall
            ),
            SizedBox(height: 5,),
            //------------- Temperature --
            Text("$tempC \u00B0 C",style:textTheme.titleMedium,),

          ],
        ),

        //============================ Wind ========================
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //--------------- title ------------
            Text(
              "Wind",
              style: textTheme.titleSmall,
            ),
            SizedBox(height: 5,),
            //------------- Wind km per hour-------
            Text("$windKPH Km/h",style: textTheme.titleMedium),
          ],
        ),

        //======================== Humidity ===========================
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Humidity",
              style: textTheme.titleSmall,
            ),
            SizedBox(height: 5,),
            Text("$humidity%",style: textTheme.titleMedium,),
          ],
        ),
      ],
    );
  }
}
