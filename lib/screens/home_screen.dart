import 'package:flutter/material.dart';
import '../services/weather_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final TextEditingController cityController = TextEditingController();
  final WeatherService weatherService = WeatherService();

  String temperature = "";
  String description = "";
  bool isLoading = false;
  String errorMessage = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // Input field
            TextField(
              controller: cityController,
              decoration: const InputDecoration(
                hintText: "Enter city",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // Search button
            ElevatedButton(
              onPressed: () async {

                if (cityController.text.isEmpty) {
                  setState(() {
                    errorMessage = "Please enter a city name";
                  });
                  return;
                }

                setState(() {
                  isLoading = true;
                  errorMessage = "";
                });

                try {
                  final data =
                      await weatherService.fetchWeather(cityController.text);

                  setState(() {
                    temperature =
                            data['main']['temp'].round().toString();
                    description = data['weather'][0]['main'];
                    isLoading = false;
                  });

                } catch (e) {
                  setState(() {
                    errorMessage = "City not found";
                    isLoading = false;
                  });
                }
              },
              child: const Text("Search"),
            ),

            const SizedBox(height: 20),

            // Loading indicator
            if (isLoading)
              const CircularProgressIndicator(),

            // Weather display
            if (temperature.isNotEmpty)
              Column(
                children: [
                  Text(
                    "$temperature °C",
                    style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),

            // Error message
            if (errorMessage.isNotEmpty)
              Text(
                errorMessage,
                style: const TextStyle(color: Colors.red),
              ),
          ],
        ),
      ),
    );
  }
}
