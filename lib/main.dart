import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/views/home_view.dart';

void main() {
  runApp(
    BlocProvider(create: (context) => GetWeatherCubit(), child: WeatherApp()),
  );
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetWeatherCubit, WeatherState>(
      builder: (context, state) {
        final weatherModel = BlocProvider.of<GetWeatherCubit>(
          context,
        ).weatherModel;

        return MaterialApp(
          theme: ThemeData(
            primarySwatch: getThemeColor(weatherModel?.weatherCondition),
          ),
          home: HomeView(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.blue;
  }
  switch (condition) {
    case "Sunny":
      return Colors.orange;

    case "Partly cloudy":
      return Colors.lightBlue;
    case "Cloudy":
    case "Freezing fog":
      return Colors.grey;
    case "Overcast":
    case "Mist":
    case "Fog":
      return Colors.blueGrey;
    case "Patchy rain possible":
      return Colors.blue;
    case "Patchy snow possible":
    case "Patchy sleet possible":
    case "Blizzard":
    case "Patchy light drizzle":
    case "Light rain":
    case "Heavy rain":
      return Colors.lightBlue;

    case "Thundery outbreaks possible":
    case "Blowing snow":
      return Colors.yellow;
    default:
      return Colors.blue; // Default color
  }
}
