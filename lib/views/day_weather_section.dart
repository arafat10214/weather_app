import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../provider/weather_provider.dart';

class DayWeatherSection extends StatelessWidget {
  final WeatherProvider provider;
  const DayWeatherSection({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Expanded(
      child: ListView.separated(
        itemCount: provider.forecastDayList.length,
        itemBuilder: (context, index) {
          //------------------ day  weather ------------
          final day = provider.forecastDayList[index].day;

          final DateTime dateTime = DateTime.parse(provider.forecastDayList[index].date);
          String formatedDayName = DateFormat("EEE,M d").format(dateTime);

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              //---------------- Day --------
              Text(formatedDayName.substring(0,3),style: textTheme.titleSmall,),
              //----------- weather icon ----
               Image.network(day["condition"]["icon"]),

              //--------------- weather type -----------
              Text(day["condition"]["text"],style: textTheme.titleSmall,),

              //-------------- temperature -----------
              Text("${day["avgtemp_c"]} \u00B0 C",style: textTheme.titleMedium,),

              //--------------- Wind -----------
              Text("${day["maxwind_kph"]}",style: textTheme.titleMedium,),
            ],
          );
        },
        separatorBuilder: (context, index) {
          return SizedBox(
            height: 10,
          );
        },
      ),
    );
  }
}
