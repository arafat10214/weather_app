class CurrentWeatherModel {
  int lastUpdatedEpoch;
  String lastUpdated;
  double tempC;
  double tempF;
  int isDay;
  Map<String, dynamic> condition;
  double windKph;
  int humidity;
  int cloud;
  double feelsLikeC;
  double feelsLikeF;

  CurrentWeatherModel({
    required this.lastUpdatedEpoch,
    required this.lastUpdated,
    required this.tempC,
    required this.tempF,
    required this.isDay,
    required this.condition,
    required this.windKph,

    required this.cloud,
    required this.feelsLikeC,
    required this.feelsLikeF,
    required this.humidity,
  });

  factory CurrentWeatherModel.fromJson(Map<String, dynamic> json) {
    return CurrentWeatherModel(
      lastUpdatedEpoch: json['last_updated_epoch'],
      lastUpdated: json['last_updated'],
      tempC: json['temp_c'],
      tempF: json['temp_f'],
      isDay: json['is_day'],
      condition: json['condition'],
      windKph: json['wind_kph'],

      humidity: json['humidity'],
      cloud: json['cloud'],
      feelsLikeC: json['feelslike_c'],
      feelsLikeF: json['feelslike_f'],
    );
  }
}
