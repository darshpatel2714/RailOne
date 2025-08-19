import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() {
  runApp(const RailOneAdminApp());
}

class RailOneAdminApp extends StatelessWidget {
  const RailOneAdminApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RailOne Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal), useMaterial3: true),
      home: const AdminLoginScreen(),
    );
  }
}

class AdminLoginScreen extends StatelessWidget {
  const AdminLoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
            TextField(controller: passwordController, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
              ),
              child: const Text('Login as Admin'),
            ),
          ],
        ),
      ),
    );
  }
}

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});
  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      const ManageUsersPage(),
      const ManageBookingsPage(),
      const ManageRefundsPage(),
      const ManageGrievancesPage(),
      const ManageFoodVendorsPage(),
      const AnalyticsPage(),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.people), label: 'Users'),
          NavigationDestination(icon: Icon(Icons.book_online), label: 'Bookings'),
          NavigationDestination(icon: Icon(Icons.attach_money), label: 'Refunds'),
          NavigationDestination(icon: Icon(Icons.report), label: 'Grievances'),
          NavigationDestination(icon: Icon(Icons.restaurant), label: 'Food'),
          NavigationDestination(icon: Icon(Icons.analytics), label: 'Analytics'),
        ],
      ),
    );
  }
}

class ManageUsersPage extends StatelessWidget {
  const ManageUsersPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Manage users (Firebase placeholder)'));
  }
}

class ManageBookingsPage extends StatelessWidget {
  const ManageBookingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Manage bookings (Firebase + trains.json reference)'));
  }
}

class ManageRefundsPage extends StatefulWidget {
  const ManageRefundsPage({super.key});
  @override
  State<ManageRefundsPage> createState() => _ManageRefundsPageState();
}

class _ManageRefundsPageState extends State<ManageRefundsPage> {
  List<dynamic> refunds = [];
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final str = await rootBundle.loadString('assets/data/refunds.json');
    setState(() => refunds = json.decode(str));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: refunds.map((e) {
        final m = e as Map<String, dynamic>;
        return ListTile(
          title: Text('${m['requestId']} • PNR ${m['pnr']}'),
          subtitle: Text('₹${m['amount']} • ${m['reason']}'),
          trailing: Text(m['status']),
        );
      }).toList(),
    );
  }
}

class ManageGrievancesPage extends StatefulWidget {
  const ManageGrievancesPage({super.key});
  @override
  State<ManageGrievancesPage> createState() => _ManageGrievancesPageState();
}

class _ManageGrievancesPageState extends State<ManageGrievancesPage> {
  List<dynamic> items = [];
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final str = await rootBundle.loadString('assets/data/grievances.json');
    setState(() => items = json.decode(str));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: items.map((e) {
        final m = e as Map<String, dynamic>;
        return ListTile(
          leading: const Icon(Icons.report),
          title: Text('${m['ticketId']} - ${m['category']}'),
          subtitle: Text(m['description']),
          trailing: Text(m['status']),
        );
      }).toList(),
    );
  }
}

class ManageFoodVendorsPage extends StatefulWidget {
  const ManageFoodVendorsPage({super.key});
  @override
  State<ManageFoodVendorsPage> createState() => _ManageFoodVendorsPageState();
}

class _ManageFoodVendorsPageState extends State<ManageFoodVendorsPage> {
  List<dynamic> vendors = [];
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final str = await rootBundle.loadString('assets/data/food.json');
    setState(() => vendors = json.decode(str));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: vendors.map((v) {
        final m = v as Map<String, dynamic>;
        return ExpansionTile(
          title: Text(m['vendorName']),
          subtitle: Text('Stations: ${(m['stations'] as List).join(', ')}'),
          children: [
            ...(m['menu'] as List).map((i) => ListTile(
                  title: Text(i['itemName']),
                  trailing: Text('₹${i['price']}'),
                ))
          ],
        );
      }).toList(),
    );
  }
}

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Analytics (Placeholder)'));
  }
}