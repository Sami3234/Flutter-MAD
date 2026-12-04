import 'package:flutter/material.dart';

import '../services/weather_service.dart';
import '../utils/app_colors.dart';

/// Full-screen error state with a Retry button.
class ErrorView extends StatelessWidget {
  final WeatherException error;
  final VoidCallback onRetry;

  const ErrorView({super.key, required this.error, required this.onRetry});

  IconData get _icon {
    switch (error.type) {
      case WeatherErrorType.noInternet:
        return Icons.wifi_off_rounded;
      case WeatherErrorType.cityNotFound:
        return Icons.location_off_rounded;
      case WeatherErrorType.timeout:
        return Icons.timer_off_rounded;
      case WeatherErrorType.invalidKey:
        return Icons.vpn_key_off_rounded;
      default:
        return Icons.error_outline_rounded;
    }
  }

  String get _title {
    switch (error.type) {
      case WeatherErrorType.noInternet:
        return 'No internet connection';
      case WeatherErrorType.cityNotFound:
        return 'City not found';
      case WeatherErrorType.timeout:
        return 'Request timed out';
      case WeatherErrorType.invalidKey:
        return 'Invalid API key';
      case WeatherErrorType.rateLimit:
        return 'Too many requests';
      default:
        return 'Something went wrong';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_icon, size: 80, color: Colors.white),
            const SizedBox(height: 16),
            Text(
              _title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              error.message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.white(0.85)),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.dark,
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
