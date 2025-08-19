import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:go_router/go_router.dart';
import 'services/firebase_service.dart';

void main() {
  runApp(const RailOneClientApp());
}

class RailOneClientApp extends StatelessWidget {
  const RailOneClientApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (c, s) => const SplashScreen()),
        GoRoute(path: '/landing', builder: (c, s) => const LandingScreen()),
        GoRoute(path: '/login', builder: (c, s) => const LoginScreen()),
        GoRoute(path: '/signup', builder: (c, s) => const SignupScreen()),
        GoRoute(path: '/profile', builder: (c, s) => const ProfileScreen()),
        GoRoute(path: '/dashboard', builder: (c, s) => const DashboardScreen()),
      ],
    );

    return MaterialApp.router(
      title: 'RailOne Mock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await FirebaseService.ensureInitialized();
    if (mounted) {
      await Future.delayed(const Duration(milliseconds: 600));
      if (mounted) context.go('/landing');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('RailOne', style: TextStyle(fontSize: 28))),
    );
  }
}

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () => context.go('/login'), child: const Text('Login')),
            TextButton(onPressed: () => context.go('/signup'), child: const Text('Sign up')),
          ],
        ),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
            TextField(controller: passwordController, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                try {
                  final cred = await FirebaseService.signInWithEmail(emailController.text.trim(), passwordController.text);
                  if (cred != null) {
                    if (context.mounted) context.go('/dashboard');
                    return;
                  }
                } catch (_) {}
                if (context.mounted) context.go('/dashboard');
              },
              child: const Text('Login'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: () => context.go('/dashboard'), child: const Text('Continue with Google')),
            OutlinedButton(onPressed: () => context.go('/dashboard'), child: const Text('Continue with Facebook')),
            OutlinedButton(onPressed: () => context.go('/dashboard'), child: const Text('Continue with LinkedIn')),
          ],
        ),
      ),
    );
  }
}

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Sign up')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
            TextField(controller: passwordController, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                try {
                  final cred = await FirebaseService.signUpWithEmail(emailController.text.trim(), passwordController.text);
                  if (cred != null) {
                    if (context.mounted) context.go('/dashboard');
                    return;
                  }
                } catch (_) {}
                if (context.mounted) context.go('/dashboard');
              },
              child: const Text('Create account'),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(child: Text('Profile update form')),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      const TicketBookingTab(),
      const PnrStatusTab(),
      const LiveTrainTab(),
      const FoodOrderingTab(),
      const WalletTab(),
      const MoreTab(),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('RailOne Dashboard')),
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.train), label: 'Book'),
          NavigationDestination(icon: Icon(Icons.confirmation_number), label: 'PNR'),
          NavigationDestination(icon: Icon(Icons.location_on), label: 'Live'),
          NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Food'),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet), label: 'Wallet'),
          NavigationDestination(icon: Icon(Icons.more_horiz), label: 'More'),
        ],
        onDestinationSelected: (i) => setState(() => _index = i),
      ),
    );
  }
}

class TicketBookingTab extends StatefulWidget {
  const TicketBookingTab({super.key});
  @override
  State<TicketBookingTab> createState() => _TicketBookingTabState();
}

class _TicketBookingTabState extends State<TicketBookingTab> {
  List<dynamic> trains = [];
  @override
  void initState() {
    super.initState();
    _loadTrains();
  }

  Future<void> _loadTrains() async {
    final jsonStr = await rootBundle.loadString('assets/data/trains.json');
    final data = json.decode(jsonStr) as List<dynamic>;
    setState(() => trains = data);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: trains.length,
      itemBuilder: (context, index) {
        final t = trains[index] as Map<String, dynamic>;
        return ListTile(
          leading: const Icon(Icons.train),
          title: Text('${t['number']} - ${t['name']}'),
          subtitle: Text('${t['source']} → ${t['destination']}  •  ${t['departureTime']} - ${t['arrivalTime']}  •  ${t['status']}'),
          trailing: ElevatedButton(onPressed: () {}, child: const Text('Book')),
        );
      },
    );
  }
}

class PnrStatusTab extends StatefulWidget {
  const PnrStatusTab({super.key});
  @override
  State<PnrStatusTab> createState() => _PnrStatusTabState();
}

class _PnrStatusTabState extends State<PnrStatusTab> {
  final controller = TextEditingController();
  Map<String, dynamic>? pnr;

  Future<void> _search() async {
    final jsonStr = await rootBundle.loadString('assets/data/pnr.json');
    final list = (json.decode(jsonStr) as List).cast<Map<String, dynamic>>();
    final found = list.firstWhere(
      (e) => e['pnr'] == controller.text.trim(),
      orElse: () => {},
    );
    setState(() => pnr = found.isEmpty ? null : found);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(controller: controller, decoration: const InputDecoration(labelText: 'Enter PNR')),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: _search, child: const Text('Check Status')),
          const SizedBox(height: 16),
          if (pnr != null) Expanded(
            child: ListView(
              children: [
                Text('PNR: ${pnr!['pnr']}'),
                Text('Train: ${pnr!['trainNumber']} - ${pnr!['trainName']}'),
                Text('From: ${pnr!['from']} → To: ${pnr!['to']}'),
                Text('Booking: ${pnr!['bookingStatus']}'),
                const SizedBox(height: 8),
                const Text('Passengers:'),
                ...((pnr!['passengers'] as List).map((p) => Text('- ${p['name']} (${p['berth']}) ${p['status']}'))),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class LiveTrainTab extends StatefulWidget {
  const LiveTrainTab({super.key});
  @override
  State<LiveTrainTab> createState() => _LiveTrainTabState();
}

class _LiveTrainTabState extends State<LiveTrainTab> {
  List<dynamic> trains = [];
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final jsonStr = await rootBundle.loadString('assets/data/trains.json');
    setState(() => trains = json.decode(jsonStr));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: trains.map((t) {
        final m = t as Map<String, dynamic>;
        return ListTile(
          title: Text('${m['number']} - ${m['name']}'),
          subtitle: Text('Status: ${m['status']}  •  ETA: ${m['liveETA']}'),
        );
      }).toList(),
    );
  }
}

class FoodOrderingTab extends StatefulWidget {
  const FoodOrderingTab({super.key});
  @override
  State<FoodOrderingTab> createState() => _FoodOrderingTabState();
}

class _FoodOrderingTabState extends State<FoodOrderingTab> {
  List<dynamic> vendors = [];
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final jsonStr = await rootBundle.loadString('assets/data/food.json');
    setState(() => vendors = json.decode(jsonStr));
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
            ...(m['menu'] as List).map((item) {
              final i = item as Map<String, dynamic>;
              return ListTile(
                title: Text(i['itemName']),
                trailing: Text('₹${i['price']}'),
              );
            })
          ],
        );
      }).toList(),
    );
  }
}

class WalletTab extends StatelessWidget {
  const WalletTab({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Wallet (Firebase-backed placeholder)'));
  }
}

class MoreTab extends StatelessWidget {
  const MoreTab({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: const Icon(Icons.money_off),
          title: const Text('Refunds & Cancellations'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RefundsScreen())),
        ),
        ListTile(
          leading: const Icon(Icons.report_problem),
          title: const Text('Grievances'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const GrievancesScreen())),
        ),
        ListTile(
          leading: const Icon(Icons.person),
          title: const Text('Profile'),
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ProfileScreen())),
        ),
      ],
    );
  }
}

class RefundsScreen extends StatefulWidget {
  const RefundsScreen({super.key});
  @override
  State<RefundsScreen> createState() => _RefundsScreenState();
}

class _RefundsScreenState extends State<RefundsScreen> {
  List<dynamic> refunds = [];
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final jsonStr = await rootBundle.loadString('assets/data/refunds.json');
    setState(() => refunds = json.decode(jsonStr));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Refunds')),
      body: ListView.builder(
        itemCount: refunds.length,
        itemBuilder: (context, index) {
          final r = refunds[index] as Map<String, dynamic>;
          return ListTile(
            leading: const Icon(Icons.receipt_long),
            title: Text('${r['requestId']} - ₹${r['amount']}'),
            subtitle: Text('PNR: ${r['pnr']}  •  Status: ${r['status']}'),
          );
        },
      ),
    );
  }
}

class GrievancesScreen extends StatefulWidget {
  const GrievancesScreen({super.key});
  @override
  State<GrievancesScreen> createState() => _GrievancesScreenState();
}

class _GrievancesScreenState extends State<GrievancesScreen> {
  List<dynamic> items = [];
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final jsonStr = await rootBundle.loadString('assets/data/grievances.json');
    setState(() => items = json.decode(jsonStr));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grievances')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final g = items[index] as Map<String, dynamic>;
          return ListTile(
            leading: const Icon(Icons.report_gmailerrorred),
            title: Text('${g['ticketId']} - ${g['category']}'),
            subtitle: Text(g['description']),
            trailing: Text(g['status']),
          );
        },
      ),
    );
  }
}