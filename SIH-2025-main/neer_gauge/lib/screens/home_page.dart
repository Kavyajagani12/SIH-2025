import 'package:flutter/material.dart';
import '../widgets/water_monitoring_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening analytics for ${station['locationName']}'),
        backgroundColor: Colors.blue[600],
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

  void _onAlertsTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Alerts feature coming soon!')),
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
            Icon(
              Icons.water_drop,
              color: Colors.blue[600],
              size: 28,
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
          IconButton(
            onPressed: _onAlertsTap,
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Alerts',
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