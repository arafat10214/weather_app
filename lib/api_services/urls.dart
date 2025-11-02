class Urls {

  //========================= API base URL ===========
  static const _baseUrl = "http://api.weatherapi.com/v1/forecast.json?key=72e7e4f689134be0b3640336252309";

  static forecastUri(String query,) => Uri.parse("$_baseUrl&q=$query&days=14");


}