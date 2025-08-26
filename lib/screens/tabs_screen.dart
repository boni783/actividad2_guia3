import 'package:flutter/material.dart';

class TabsScreen extends StatelessWidget {
  const TabsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 10,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              const TabBar(
                isScrollable: true,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                tabs: [
                  Tab(text: 'Tab 1'),
                  Tab(text: 'Tab 2'),
                  Tab(text: 'Tab 3'),
                  Tab(text: 'Tab 4'),
                  Tab(text: 'Tab 5'),
                  Tab(text: 'Tab 6'),
                  Tab(text: 'Tab 7'),
                  Tab(text: 'Tab 8'),
                  Tab(text: 'Tab 9'),
                  Tab(text: 'Tab 10'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _buildTabContent(Colors.redAccent, Icons.ac_unit),
                    _buildTabContent(Colors.orangeAccent, Icons.access_alarm),
                    _buildTabContent(
                      Colors.yellowAccent,
                      Icons.account_balance,
                    ),
                    _buildTabContent(Colors.greenAccent, Icons.adb),
                    _buildTabContent(
                      Colors.tealAccent,
                      Icons.airplanemode_active,
                    ),
                    _buildTabContent(Colors.blueAccent, Icons.anchor),
                    _buildTabContent(Colors.indigoAccent, Icons.android),
                    _buildTabContent(Colors.purpleAccent, Icons.apple),
                    _buildTabContent(Colors.pinkAccent, Icons.audiotrack),
                    _buildTabContent(Colors.brown, Icons.auto_awesome),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(Color color, IconData icon) {
    return ColoredBox(
      color: color,
      child: Center(child: Icon(icon, size: 100, color: Colors.white)),
    );
  }
}
