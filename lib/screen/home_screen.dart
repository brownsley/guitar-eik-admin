import 'package:flutter/material.dart';
import 'package:guitar_eik_admin/page/dashbord_page.dart';
import 'package:guitar_eik_admin/service/jwt_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? status;

  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const DashbordPage(),
    const Center(child: Text('Settings Page')),
    const Center(child: Text('Profile Page')),
  ];

  @override
  void initState() {
    super.initState();
    _loadTokenStatus();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> _loadTokenStatus() async {
    final TokenService tokenService = TokenService();
    await tokenService.checkTokenStatus(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) {
          _onItemTapped(value);
        },
        destinations: <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
