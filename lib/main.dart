import 'package:flutter/material.dart';

void main() {
  runApp(const DashboardApp());
}

class DashboardApp extends StatelessWidget {
  const DashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive Dashboard',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const DashboardHomePage(),
    );
  }
}

/// The main layout of the dashboard.
/// It uses MediaQuery to determine the screen width and adapts accordingly.
class DashboardHomePage extends StatelessWidget {
  const DashboardHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    // We define a simple breakpoint for desktop vs mobile
    final isDesktop = screenWidth > 800;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      // On mobile, we show a hamburger menu. On desktop, we hide it because we'll have a side menu.
      drawer: isDesktop ? null : const MobileDrawer(),
      appBar: isDesktop
          ? null
          : AppBar(
              title: const Text('Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
              backgroundColor: Colors.white,
              foregroundColor: Colors.black87,
              elevation: 1,
            ),
      body: Row(
        children: [
          // 2. Using Flexible/Expanded to manage layout proportions
          // Show side menu only on desktop screens
          if (isDesktop) 
            const Expanded(
              flex: 2, 
              child: SideMenu()
            ),
          const Expanded(
            flex: 8,
            child: DashboardContent(),
          ),
        ],
      ),
    );
  }
}

/// A simple Drawer for mobile view.
class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      // 3. Using ListView for the menu items
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.indigo),
            child: Text(
              'Menu', 
              style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)
            ),
          ),
          ListTile(leading: const Icon(Icons.dashboard, color: Colors.indigo), title: const Text('Dashboard'), onTap: () {}),
          ListTile(leading: const Icon(Icons.people), title: const Text('Users'), onTap: () {}),
          ListTile(leading: const Icon(Icons.settings), title: const Text('Settings'), onTap: () {}),
        ],
      ),
    );
  }
}

/// A static Side Menu for desktop view.
class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(24.0),
            child: Text(
              'DashLogo', 
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.indigo)
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard, color: Colors.indigo), 
            title: const Text('Dashboard', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
            selected: true,
            selectedTileColor: Colors.indigo.withOpacity(0.1),
            onTap: () {},
          ),
          ListTile(leading: const Icon(Icons.people), title: const Text('Users'), onTap: () {}),
          ListTile(leading: const Icon(Icons.bar_chart), title: const Text('Analytics'), onTap: () {}),
          ListTile(leading: const Icon(Icons.settings), title: const Text('Settings'), onTap: () {}),
        ],
      ),
    );
  }
}

/// The core content of the dashboard.
class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = 2;
    if (screenWidth > 1200) {
      crossAxisCount = 4;
    } else if (screenWidth > 800) {
      crossAxisCount = 3;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Overview', 
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87)
          ),
          const SizedBox(height: 16),
          
        
          Flexible(
            flex: 2,
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.6,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                final titles = ['Total Sales', 'Active Users', 'New Signups', 'Revenue'];
                final values = ['\$45,231', '3,452', '124', '\$12,450'];
                final icons = [Icons.attach_money, Icons.person, Icons.person_add, Icons.trending_up];
                final colors = [Colors.green, Colors.blue, Colors.orange, Colors.purple];

                return StatCard(
                  title: titles[index],
                  value: values[index],
                  icon: icons[index],
                  color: colors[index],
                );
              },
            ),
          ),
          
          const SizedBox(height: 24),
          const Text(
            'Recent Activity', 
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)
          ),
          const SizedBox(height: 16),
          
          // 5. Using ListView for the activity feed
          // We wrap it in Expanded so it takes up all remaining available vertical space
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: ListView.separated(
                  itemCount: 15,
                  separatorBuilder: (context, index) => Divider(height: 1, color: Colors.grey[200]),
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      leading: CircleAvatar(
                        backgroundColor: Colors.indigo.withOpacity(0.1),
                        child: const Icon(Icons.notifications, color: Colors.indigo),
                      ),
                      title: Text('Activity Item #${index + 1}', style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('This is a description for the recent activity item ${index + 1}.'),
                      trailing: Text('${index * 5}m ago', style: TextStyle(color: Colors.grey[500])),
                      onTap: () {},
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
}
class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  title, 
                  style: TextStyle(color: Colors.grey[600], fontSize: 16, fontWeight: FontWeight.w500),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
            ],
          ),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
