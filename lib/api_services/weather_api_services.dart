import 'dart:convert';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';


class WeatherApiServices {

//=================== Get Data ====================================
 static Future<dynamic> getData (Uri url) async {
    try{
      final Logger logger = Logger();

      final Response response = await http.get(url);

      if(response.statusCode == 200){
        final decoded = jsonDecode(response.body);
        return decoded;
      }
      else{
        logger.e(" Response failed ! ${response.statusCode}");
      }
    }  
    catch(e){
      throw e.toString();
    }

  }






}
