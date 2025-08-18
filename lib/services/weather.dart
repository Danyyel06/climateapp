import 'package:weatherapp/services/networking.dart';
import 'package:weatherapp/services/location.dart';

class WeatherModel {
  Future<dynamic> getWeatherBasedOnLocation(String typedName) async {
    NetworkHelper networkHelper = NetworkHelper(
      "https://api.weatherapi.com/v1/current.json?key=e01c0486c8c34c0387d120352251408&q=$typedName",
    );
    var locationWeather = await networkHelper.getData();
    return locationWeather;
  }

  Future<dynamic> getweatherData() async {
    // Code to get my location
    Location myNewLocation = Location();
    await myNewLocation.getCurrentLocation();
    //Code to fetch data from the weather API
    NetworkHelper networkHelper = NetworkHelper(
      "https://api.weatherapi.com/v1/current.json?key=e01c0486c8c34c0387d120352251408&q=${myNewLocation.longitude},${myNewLocation.latitude}",
    );
    var weather = await networkHelper.getData();
    return weather;
  }

  String getWeatherIcon(int condition) {
    if (condition < 300) {
      return '🌩';
    } else if (condition < 400) {
      return '🌧';
    } else if (condition < 600) {
      return '☔️';
    } else if (condition < 700) {
      return '☃️';
    } else if (condition < 800) {
      return '🌫';
    } else if (condition == 800) {
      return '☀️';
    } else if (condition <= 804) {
      return '☁️';
    } else {
      return '🤷‍';
    }
  }

  String getMessage(int temp) {
    if (temp > 25) {
      return 'It\'s 🍦 time';
    } else if (temp > 20) {
      return 'Time for shorts and 👕';
    } else if (temp < 10) {
      return 'You\'ll need 🧣 and 🧤';
    } else {
      return 'Bring a 🧥 just in case';
    }
  }
}
