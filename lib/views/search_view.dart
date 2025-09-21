import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';

class SearchView extends StatelessWidget {
  SearchView({super.key});
  String? cityName;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Colors.lightBlue,
        title: Text(
          "Search City",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: TextField(
            onSubmitted: (value) {
              cityName = value;
              if (value.trim().isEmpty) {
                // عرض رسالة تنبيه
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('من فضلك أدخل اسم المدينة'),
                    backgroundColor: Colors.black45,
                  ),
                );
                return;
              }

              cityName = value.trim();
              var getWeatherCubit = BlocProvider.of<GetWeatherCubit>(context);
              getWeatherCubit.cityName = cityName;
              getWeatherCubit.getWeather(cityName: cityName!);
              Navigator.pop(context);
            },

            // keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                vertical: 32,
                horizontal: 16,
              ),
              labelText: "search",
              labelStyle: TextStyle(color: Colors.blue),
              hintText: "enter your city",
              suffixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
