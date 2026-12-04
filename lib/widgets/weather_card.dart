import 'package:flutter/material.dart';

// =====================================================
// DỮ LIỆU DỰ BÁO
// =====================================================

class WeatherForecast {
  final String day;
  final IconData icon;
  final String temperature;

  const WeatherForecast({
    required this.day,
    required this.icon,
    required this.temperature,
  });
}

// =====================================================
// WIDGET THẺ THỜI TIẾT
// =====================================================

class WeatherCard extends StatelessWidget {
  final String city;
  final String date;
  final String temperature;
  final String condition;
  final String feelsLike;
  final IconData weatherIcon;
  final List<WeatherForecast> forecasts;
  final List<Color> gradientColors;

  const WeatherCard({
    super.key,
    required this.city,
    required this.date,
    required this.temperature,
    required this.condition,
    required this.feelsLike,
    required this.weatherIcon,
    required this.forecasts,
    this.gradientColors = const [
      Color(0xFF2864D9),
      Color(0xFF10427D),
    ],
  });

  // =================================================
  // MỘT CỘT DỰ BÁO
  // =================================================

  Widget buildForecastItem(WeatherForecast item) {
    return Expanded(
      child: Column(
        children: [
          // THỨ
          Opacity(
            opacity: 0.85,
            child: Text(
              item.day,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ICON THỜI TIẾT
          Icon(
            item.icon,
            color: Colors.white,
            size: 24,
          ),

          const SizedBox(height: 10),

          // NHIỆT ĐỘ
          Text(
            item.temperature,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // =================================================
  // GIAO DIỆN THẺ THỜI TIẾT
  // =================================================

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),

        // NỀN CHUYỂN SẮC CHÉO
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        boxShadow: [
          BoxShadow(
            color: gradientColors.first.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // TÊN THÀNH PHỐ
          Text(
            city,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 5),

          // NGÀY
          Opacity(
            opacity: 0.75,
            child: Text(
              date,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // NHIỆT ĐỘ VÀ ICON THỜI TIẾT
          Row(
            children: [
              Expanded(
                child: Text(
                  '$temperature°',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 52,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.13),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  weatherIcon,
                  size: 34,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // TÌNH TRẠNG THỜI TIẾT
          Opacity(
            opacity: 0.85,
            child: Text(
              '$condition · Cảm giác như $feelsLike°',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ĐƯỜNG PHÂN CÁCH
          Divider(
            color: Colors.white.withOpacity(0.3),
            thickness: 1,
            height: 1,
          ),

          const SizedBox(height: 20),

          // BỐN CỘT DỰ BÁO
          Row(
            children: forecasts.map((item) {
              return buildForecastItem(item);
            }).toList(),
          ),
        ],
      ),
    );
  }
}