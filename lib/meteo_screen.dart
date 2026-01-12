import 'package:flutter/material.dart';
import 'package:meteo_app/prevision_card.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MeteoScreen extends StatefulWidget {
  const MeteoScreen({super.key});

  @override
  State<MeteoScreen> createState() => _MeteoScreenState();
}

class _MeteoScreenState extends State<MeteoScreen> {
  final String keyApi = "03e42fdc02d3c9774c865ea543c71a9f";
  final String city = 'Dakar';
  double temperature = 0;
  String description = "";
  final String currentSky = "";
  @override
  void initState() {
    super.initState();
    getMeteo();
  }

  Future<Map<String, dynamic>> getMeteo() async {
    final Uri url = Uri.parse(
      "https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=$keyApi&units=metric&lang=fr",
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Impossible de récupérer la météo");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Météo App', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {});
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: getMeteo(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: const CircularProgressIndicator.adaptive());
          } else if (snapshot.hasError) {
            return Center(child: Text("erreur: ${snapshot.error}"));
          } else if (snapshot.hasData) {
            final data = snapshot.data!;
            final currentData = data['list'][0];
            final temperature = currentData['main']['temp'];
            final currentSky = currentData['weather'][0]['main'];
            final currentPressure = currentData['main']['pressure'];
            final currentHumidity = currentData['main']['humidity'];
            final currentWind = currentData['wind']['speed'];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      elevation: 12.0,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Text(
                              '$temperature °',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 40,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Icon(
                              currentData == 'Clouds' || currentData == 'Rain'
                                  ? Icons.cloud
                                  : Icons.sunny,
                              size: 50.0,
                            ),
                            const SizedBox(height: 20),
                            Text('$currentSky', style: TextStyle(fontSize: 20)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  const Text(
                    'Prévision Méteo',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  const SizedBox(height: 20),
                  const SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        // 1er item
                        PrevisionCard(
                          heure: '09:00',
                          icon: Icons.cloud,
                          temperature: '301.17',
                        ),
                        // 2e item
                        PrevisionCard(
                          heure: '16:00',
                          icon: Icons.cloud,
                          temperature: '201.20',
                        ),
                        // 3e item
                        PrevisionCard(
                          heure: '05:00',
                          icon: Icons.cloud,
                          temperature: '190.20',
                        ),
                        // 4e item
                        PrevisionCard(
                          heure: '20:00',
                          icon: Icons.cloud,
                          temperature: '300.87',
                        ),
                        // 5e item
                        PrevisionCard(
                          heure: '15:00',
                          icon: Icons.cloud,
                          temperature: '370.20',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Informations Supplémentaires',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  const SizedBox(height: 20),
                  // Informations Supplémentaires
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // 1er item
                        Column(
                          children: [
                            Icon(Icons.oil_barrel),
                            SizedBox(height: 14),
                            Text('Humidity'),
                            SizedBox(height: 14),
                            Text(
                              '$currentHumidity',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        // 2e item
                        SizedBox(width: 40),
                        Column(
                          children: [
                            Icon(Icons.wind_power),
                            SizedBox(height: 14),
                            Text('Wind Speed'),
                            SizedBox(height: 14),
                            Text(
                              '$currentWind ',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        // 3e item
                        SizedBox(width: 40),
                        Column(
                          children: [
                            Icon(Icons.umbrella),
                            SizedBox(height: 14),
                            Text('Pressure'),
                            SizedBox(height: 14),
                            Text(
                              '$currentPressure',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          } else {
            return Center(child: const Text("Aucune donnée disponible"));
          }
        },
      ),
    );
  }
}
