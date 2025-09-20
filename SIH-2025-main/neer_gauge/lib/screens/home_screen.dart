import 'package:flutter/material.dart';
import '../widgets/water_monitoring_card.dart';
import '../widgets/neergauge_logo.dart';
import '../models/station_model.dart';
import '../models/alert_model.dart';
import '../theme/app_colors.dart';
import 'station_details_screen.dart';
import 'alerts_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _showAllCards = false;

  // Sample data for water monitoring stations
  final List<Map<String, dynamic>> _monitoringStations = [
    {
      'locationName': 'Karnataka - Bangalore North',
      'status': 'Low',
      'waterLevel': 8.7,
      'waterLevelTrend': 'Up',
      'rechargeRate': 1.70,
      'lastUpdated': '79 mins ago',
      'isActive': true,
    },
    {
      'locationName': 'Tamil Nadu - Chennai Central',
      'status': 'Medium',
      'waterLevel': 12.3,
      'waterLevelTrend': 'Down',
      'rechargeRate': 0.95,
      'lastUpdated': '2 hours ago',
      'isActive': true,
    },
    {
      'locationName': 'Maharashtra - Mumbai West',
      'status': 'High',
      'waterLevel': 15.8,
      'waterLevelTrend': 'Up',
      'rechargeRate': 2.15,
      'lastUpdated': '45 mins ago',
      'isActive': true,
    },
    {
      'locationName': 'Gujarat - Ahmedabad',
      'status': 'Low',
      'waterLevel': 6.2,
      'waterLevelTrend': 'Flat',
      'rechargeRate': 1.25,
      'lastUpdated': '1 hour ago',
      'isActive': false,
    },
    {
      'locationName': 'Rajasthan - Jaipur',
      'status': 'Medium',
      'waterLevel': 11.1,
      'waterLevelTrend': 'Down',
      'rechargeRate': 0.85,
      'lastUpdated': '3 hours ago',
      'isActive': true,
    },
    {
      'locationName': 'Kerala - Kochi',
      'status': 'Low',
      'waterLevel': 7.9,
      'waterLevelTrend': 'Up',
      'rechargeRate': 1.45,
      'lastUpdated': '30 mins ago',
      'isActive': true,
    },
  ];

  List<Map<String, dynamic>> get _filteredStations {
    final searchQuery = _searchController.text.toLowerCase();
    if (searchQuery.isEmpty) {
      return _showAllCards ? _monitoringStations : _monitoringStations.take(3).toList();
    }
    
    final filtered = _monitoringStations.where((station) {
      return station['locationName'].toLowerCase().contains(searchQuery);
    }).toList();
    
    return _showAllCards ? filtered : filtered.take(3).toList();
  }

  void _onCardTap(Map<String, dynamic> station) {
    // Find the corresponding station from mockStations for details
    final stations = mockStations();
    final matchingStation = stations.firstWhere(
      (s) => s.location.contains(station['locationName'].split(' - ')[0]),
      orElse: () => stations.first,
    );
    
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => StationDetailsScreen(station: matchingStation),
      ),
    );
  }

  void _onProfileTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile feature coming soon!')),
    );
  }

  void _onSettingsTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings feature coming soon!')),
    );
  }

  Widget _buildAlertIcon() {
    final unreadCount = mockAlerts().where((a) => !a.isRead).length;
    
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const AlertsScreen()),
            );
          },
          icon: const Icon(Icons.warning_amber_outlined),
          tooltip: 'Alerts',
        ),
        if (unreadCount > 0)
          Positioned(
            right: 6,
            top: 6,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.statusCritical,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              constraints: const BoxConstraints(
                minWidth: 20,
                minHeight: 20,
              ),
              child: Text(
                unreadCount > 9 ? '9+' : unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: Colors.black.withOpacity(0.1),
        title: Row(
          children: [
            const NeerGaugeLogo(
              size: 28,
              showText: false,
            ),
            const SizedBox(width: 12),
            Text(
              'NeerGauge',
              style: TextStyle(
                color: Colors.blue[700],
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          // Online status indicator
          Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.statusOptimal.withOpacity(0.15),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.wifi, color: AppColors.statusOptimal, size: 16),
                const SizedBox(width: 4),
                Text(
                  'Online',
                  style: TextStyle(
                    color: AppColors.statusOptimal,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          // Clickable alert icon with badge
          _buildAlertIcon(),
          IconButton(
            onPressed: _onProfileTap,
            icon: const Icon(Icons.person_outline),
            tooltip: 'Profile',
          ),
          IconButton(
            onPressed: _onSettingsTap,
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Settings',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by district or state',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blue[600]!),
                ),
                filled: true,
                fillColor: Colors.grey[50],
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),
          ),
          
          // Water Monitoring Cards
          Expanded(
            child: _filteredStations.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No stations found',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try searching with different keywords',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredStations.length + (_showAllCards ? 0 : 1),
                    itemBuilder: (context, index) {
                      if (index == _filteredStations.length && !_showAllCards) {
                        // Load More Button
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _showAllCards = true;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue[600],
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Load More',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        );
                      }
                      
                      final station = _filteredStations[index];
                      return WaterMonitoringCard(
                        locationName: station['locationName'],
                        status: station['status'],
                        waterLevel: station['waterLevel'],
                        waterLevelTrend: station['waterLevelTrend'],
                        rechargeRate: station['rechargeRate'],
                        lastUpdated: station['lastUpdated'],
                        isActive: station['isActive'],
                        onTap: () => _onCardTap(station),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
