import 'package:flutter/material.dart';

enum GroundwaterStatusType {
  critical,
  low,
  medium,
  good,
  excellent,
}

class GroundwaterStatus {
  final String id;
  final String title;
  final String description;
  final GroundwaterStatusType status;
  final int count;
  final double percentage;
  final String icon;
  final Color color;
  final DateTime lastUpdated;

  const GroundwaterStatus({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.count,
    required this.percentage,
    required this.icon,
    required this.color,
    required this.lastUpdated,
  });

  static Color getStatusColor(GroundwaterStatusType status) {
    switch (status) {
      case GroundwaterStatusType.critical:
        return const Color(0xFFEF4444); // Red
      case GroundwaterStatusType.low:
        return const Color(0xFFF97316); // Orange
      case GroundwaterStatusType.medium:
        return const Color(0xFFEAB308); // Yellow
      case GroundwaterStatusType.good:
        return const Color(0xFF22C55E); // Green
      case GroundwaterStatusType.excellent:
        return const Color(0xFF16A34A); // Dark Green
    }
  }

  static String getStatusIcon(GroundwaterStatusType status) {
    switch (status) {
      case GroundwaterStatusType.critical:
        return '⚠️';
      case GroundwaterStatusType.low:
        return '🔻';
      case GroundwaterStatusType.medium:
        return '⚡';
      case GroundwaterStatusType.good:
        return '✅';
      case GroundwaterStatusType.excellent:
        return '🌟';
    }
  }
}

List<GroundwaterStatus> getGroundwaterStatuses() {
  final now = DateTime.now();
  
  return [
    GroundwaterStatus(
      id: '1',
      title: 'Critical',
      description: 'Stations requiring immediate attention',
      status: GroundwaterStatusType.critical,
      count: 23,
      percentage: 8.2,
      icon: GroundwaterStatus.getStatusIcon(GroundwaterStatusType.critical),
      color: GroundwaterStatus.getStatusColor(GroundwaterStatusType.critical),
      lastUpdated: now,
    ),
    GroundwaterStatus(
      id: '2',
      title: 'Low',
      description: 'Stations with below-average water levels',
      status: GroundwaterStatusType.low,
      count: 45,
      percentage: 16.1,
      icon: GroundwaterStatus.getStatusIcon(GroundwaterStatusType.low),
      color: GroundwaterStatus.getStatusColor(GroundwaterStatusType.low),
      lastUpdated: now,
    ),
    GroundwaterStatus(
      id: '3',
      title: 'Medium',
      description: 'Stations with moderate water levels',
      status: GroundwaterStatusType.medium,
      count: 78,
      percentage: 27.9,
      icon: GroundwaterStatus.getStatusIcon(GroundwaterStatusType.medium),
      color: GroundwaterStatus.getStatusColor(GroundwaterStatusType.medium),
      lastUpdated: now,
    ),
    GroundwaterStatus(
      id: '4',
      title: 'Good',
      description: 'Stations with healthy water levels',
      status: GroundwaterStatusType.good,
      count: 89,
      percentage: 31.8,
      icon: GroundwaterStatus.getStatusIcon(GroundwaterStatusType.good),
      color: GroundwaterStatus.getStatusColor(GroundwaterStatusType.good),
      lastUpdated: now,
    ),
    GroundwaterStatus(
      id: '5',
      title: 'Excellent',
      description: 'Stations with optimal water levels',
      status: GroundwaterStatusType.excellent,
      count: 45,
      percentage: 16.1,
      icon: GroundwaterStatus.getStatusIcon(GroundwaterStatusType.excellent),
      color: GroundwaterStatus.getStatusColor(GroundwaterStatusType.excellent),
      lastUpdated: now,
    ),
  ];
}
