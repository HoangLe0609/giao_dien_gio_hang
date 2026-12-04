import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../widgets/weather_card.dart';

class WeatherCardScreen extends StatelessWidget {
  const WeatherCardScreen({super.key});

  // DỰ BÁO MẪU BỐN NGÀY
  static const List<WeatherForecast> hueForecast = [
    WeatherForecast(
      day: 'T3',
      icon: Icons.wb_sunny,
      temperature: '28°',
    ),
    WeatherForecast(
      day: 'T4',
      icon: Icons.cloud,
      temperature: '28°',
    ),
    WeatherForecast(
      day: 'T5',
      icon: Icons.wb_sunny,
      temperature: '28°',
    ),
    WeatherForecast(
      day: 'T6',
      icon: Icons.cloud,
      temperature: '28°',
    ),
  ];

  static const List<WeatherForecast> danangForecast = [
    WeatherForecast(
      day: 'T3',
      icon: Icons.wb_sunny,
      temperature: '30°',
    ),
    WeatherForecast(
      day: 'T4',
      icon: Icons.wb_sunny,
      temperature: '31°',
    ),
    WeatherForecast(
      day: 'T5',
      icon: Icons.cloud,
      temperature: '29°',
    ),
    WeatherForecast(
      day: 'T6',
      icon: Icons.wb_cloudy,
      temperature: '28°',
    ),
  ];

  static const List<WeatherForecast> hanoiForecast = [
    WeatherForecast(
      day: 'T3',
      icon: Icons.cloud,
      temperature: '24°',
    ),
    WeatherForecast(
      day: 'T4',
      icon: Icons.wb_cloudy,
      temperature: '25°',
    ),
    WeatherForecast(
      day: 'T5',
      icon: Icons.cloud,
      temperature: '23°',
    ),
    WeatherForecast(
      day: 'T6',
      icon: Icons.wb_sunny,
      temperature: '26°',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Thẻ thời tiết',
          style: TextStyle(fontSize: 18),
        ),
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(
            AppSizes.pagePadding,
          ),
          children: const [
            // THẺ THỜI TIẾT HUẾ
            WeatherCard(
              city: 'Thành phố Huế',
              date: 'Thứ Hai, 28/09',
              temperature: '32',
              condition: 'Nắng nhẹ',
              feelsLike: '35',
              weatherIcon: Icons.wb_sunny,
              forecasts: hueForecast,
            ),

            SizedBox(height: 20),

            // THẺ THỜI TIẾT ĐÀ NẴNG
            WeatherCard(
              city: 'Thành phố Đà Nẵng',
              date: 'Thứ Hai, 28/09',
              temperature: '30',
              condition: 'Nắng đẹp',
              feelsLike: '33',
              weatherIcon: Icons.wb_sunny,
              forecasts: danangForecast,
              gradientColors: [
                Color(0xFF087EAF),
                Color(0xFF164477),
              ],
            ),

            SizedBox(height: 20),

            // THẺ THỜI TIẾT HÀ NỘI
            WeatherCard(
              city: 'Thành phố Hà Nội',
              date: 'Thứ Hai, 28/09',
              temperature: '24',
              condition: 'Nhiều mây',
              feelsLike: '25',
              weatherIcon: Icons.cloud,
              forecasts: hanoiForecast,
              gradientColors: [
                Color(0xFF526A96),
                Color(0xFF233B64),
              ],
            ),
          ],
        ),
      ),
    );
  }
}