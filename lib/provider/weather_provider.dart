import 'package:flutter/cupertino.dart';
import 'package:logger/logger.dart';
import '../api_services/weather_api_services.dart';
import '../models/current_weather_model.dart';
import '../models/location_model.dart';
import '../models/weather_forecast_day_model.dart';

class WeatherProvider extends ChangeNotifier {
  //================ Weather forecastDay List ======================
   List<WeatherForecastDayModel> forecastDayList = [];

  //============ Location data model ======
  LocationModel? locationDataModel;

  //================ Current Data model ===========
  CurrentWeatherModel? currentDataModel;

  //================= progress indication show =========
  bool isLoading = false;

  //=== console data show colorful for that Logger initialize ==========
  final Logger logger = Logger();

  //============== get weather data method =======================================
  Future<void> getWeatherData(Uri url) async {
    try {
      //------------- loading progress show -----------
      isLoading = true;
      notifyListeners();

      final response = await WeatherApiServices.getData(
        url
      );

      //----------------- response check ---------
      if (response != null) {
        locationDataModel = LocationModel.fromJson(response["location"]);
        currentDataModel = CurrentWeatherModel.fromJson(response["current"]);

        forecastDayList.clear();
        for(var i in response["forecast"]["forecastday"]){
          logger.i("response map : $i");
          forecastDayList.add(WeatherForecastDayModel.fromJson(i));
        }
        logger.i(" ForecastDay list length : ${response["forecast"]["forecastday"].length}");
      } else {
        logger.e("Weather data load failed !");
      }
      //------------- loading progress off -----------
      isLoading = false;
      notifyListeners();
    } catch (e) {
      logger.e(e.toString());
    }
  }
}
