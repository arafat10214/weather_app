import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../api_services/urls.dart';
import '../provider/location_provider.dart';
import '../provider/weather_provider.dart';
import '../views/drawer_and_theme_toggle_section.dart';
import '../views/hourly_weather_section.dart';
import '../widgets/weather_info_row.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {

      final locationProvider = context.read<LocationProvider>();
      await locationProvider.getLocation();

      if (locationProvider.latitude.isNotEmpty &&
          locationProvider.longitude.isNotEmpty) {
        final getWeather = context.read<WeatherProvider>().getWeatherData(
          Urls.forecastUri(
            "Dhaka",
          )
        );
        await getWeather;
      } else {
        Logger().w(
          "Latitude or Longitude is empty. Could not fetch weather data.",
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),

            child: Consumer<WeatherProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return SizedBox(
                    height: screenSize.height,
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.blue),
                    ),
                  );
                } else if (provider.locationDataModel == null ||
                    provider.currentDataModel == null) {
                  return SizedBox(
                    height: screenSize.height,
                    child: Center(child: Text("No data")),
                  );
                }
                final DateTime dateTime = DateTime.parse(
                  provider.locationDataModel!.localtime,
                );

                String formatedDate = DateFormat("d,MMM").format(dateTime);

                return Column(
                  children: [
                    SizedBox(height: 35),

                    //------------------ Menu and Theme section ----------------------
                    DrawerAndThemeToggleSection(),

                    SizedBox(height: 35),

                    //==================== Current Weather Section ======================
                    //-------------- location -----------------
                    Text(
                      provider.locationDataModel!.name,
                      style: textTheme.headlineSmall,
                    ),
                    SizedBox(height: 30),
                    //----------------- date ------------
                    Text("Today, $formatedDate", style: textTheme.titleSmall),

                    SizedBox(height: 35),
                    //----------------------- Weather image ------------------
                    Image.network(
                      provider.currentDataModel!.condition["icon"],
                      height: screenSize.height * .20,
                      fit: BoxFit.cover,
                      errorBuilder: (context, _, _) {
                        return Image.network(
                          "https://www.climateandweather.net/wp-content/uploads/2022/08/hero-3.jpg",
                        );
                      },
                    ),

                    //--------------------- Current Temperature -------------
                    SizedBox(height: 25),
                    Text(
                      "${provider.currentDataModel!.tempC} \u00B0 C",
                      style: textTheme.displaySmall,
                    ),
                    SizedBox(height: 30),

                    //-------------------------- weather type ------------
                    Text(
                      provider.currentDataModel!.condition["text"],
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 30),
                    //----------------- Temp Wind Humidity ------------
                    WeatherInfoRow(
                      tempC: provider.currentDataModel!.tempC,
                      windKPH: provider.currentDataModel!.windKph,
                      humidity: provider.currentDataModel!.humidity,
                    ),

                    SizedBox(height: 45),
                    //=================== Today Hourly Weather Section  ========================
                    HourlyWeatherSection(provider: provider),
                    SizedBox(height: 30),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
