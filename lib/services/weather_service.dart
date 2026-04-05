import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "3e9e4c897d4f208bba7c91ee73eaa03c";

  Future<Map<String, dynamic>> getCurrentWeather(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&appid=$apiKey";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception("Weather API error");
    }

    return jsonDecode(response.body);
  }
}
