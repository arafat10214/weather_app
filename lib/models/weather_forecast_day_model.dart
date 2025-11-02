class WeatherForecastDayModel {
  final String date;
  final Map<String, dynamic> day;
  final List<dynamic> hour;

  WeatherForecastDayModel({
    required this.date,
    required this.day,
    required this.hour,
  });

  factory WeatherForecastDayModel.fromJson(Map<String, dynamic> json) {
    return WeatherForecastDayModel(
      date: json["date"],
      day: json["day"],
      hour: json["hour"],
    );
  }
}
