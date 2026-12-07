import 'package:flutter/material.dart';

class ComingSoonVehicle {
  final String title;
  final String categoryTag;
  final String description;
  final IconData icon;

  const ComingSoonVehicle({
    required this.title,
    required this.categoryTag,
    required this.description,
    required this.icon,
  });
}

const List<ComingSoonVehicle> kComingSoonVehicles = [
  ComingSoonVehicle(
    title: '4-Wheeler Passenger',
    categoryTag: 'Coming Soon',
    description: 'परिवार और दूर-दराज अप-डाउन सफर के लिए चारपहिया सवारी',
    icon: Icons.directions_car_rounded,
  ),
  ComingSoonVehicle(
    title: 'Pick-Up',
    categoryTag: 'Coming Soon',
    description: 'व्यापार व मध्यम सामान ढोने के लिए पिकअप वाहन',
    icon: Icons.local_shipping_rounded,
  ),
  ComingSoonVehicle(
    title: 'Chhota Mini Truck',
    categoryTag: 'Coming Soon',
    description: 'घरेलू व बाजार का सामान ढोने के लिए छोटा मिनी ट्रक',
    icon: Icons.airport_shuttle_rounded,
  ),
  ComingSoonVehicle(
    title: 'Chhota E-Rickshaw (सामान ढोने वाला)',
    categoryTag: 'Coming Soon',
    description: 'लोकल मार्केट और छोटे सामान की ढुलाई के लिए ई-रिक्शा लोडर',
    icon: Icons.electric_rickshaw_rounded,
  ),
  ComingSoonVehicle(
    title: 'अन्य बड़ा सामान ढोने वाले वाहन',
    categoryTag: 'Coming Soon',
    description: 'भविष्य में जुड़ने वाले बड़े व भारी सामान ढोने के वाहन',
    icon: Icons.fire_truck_rounded,
  ),
];

class ReadyLoginRecord {
  final String role;
  final String name;
  final String phone;
  final String vehicleType;
  final String vehicleNumber;
  final DateTime loggedInAt;

  ReadyLoginRecord({
    required this.role,
    required this.name,
    required this.phone,
    required this.vehicleType,
    required this.vehicleNumber,
    required this.loggedInAt,
  });
}

class ApnaRideReadyStore {
  ApnaRideReadyStore._();
  static final ApnaRideReadyStore instance = ApnaRideReadyStore._();

  final List<ReadyLoginRecord> records = [];

  void addLogin({
    required String role,
    required String name,
    required String phone,
    String vehicleType = '',
    String vehicleNumber = '',
  }) {
    records.insert(
      0,
      ReadyLoginRecord(
        role: role,
        name: name.trim().isEmpty
            ? (role == 'driver' ? 'Driver' : 'Customer')
            : name.trim(),
        phone: phone.trim(),
        vehicleType: vehicleType,
        vehicleNumber: vehicleNumber.trim().toUpperCase(),
        loggedInAt: DateTime.now(),
      ),
    );
  }

  List<ReadyLoginRecord> getTodayDriverLogins() {
    final now = DateTime.now();
    final Map<String, ReadyLoginRecord> uniqueByPhone = {};
    for (final r in records) {
      final isToday = r.loggedInAt.year == now.year &&
          r.loggedInAt.month == now.month &&
          r.loggedInAt.day == now.day;
      if (isToday && r.role == 'driver' && !uniqueByPhone.containsKey(r.phone)) {
        uniqueByPhone[r.phone] = r;
      }
    }
    return uniqueByPhone.values.toList();
  }

  int getTodayDriverCount() => getTodayDriverLogins().length;
}

class ApnaRideReadyApp extends StatelessWidget {
  const ApnaRideReadyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Apna Ride',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6FAF8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F766E),
          primary: const Color(0xFF0F766E),
          secondary: const Color(0xFFD97706),
          surface: const Color(0xFFF6FAF8),
        ),
      ),
      home: const ReadyHomeRoleScreen(),
    );
  }
}

class ReadyHomeRoleScreen extends StatefulWidget {
  const ReadyHomeRoleScreen({super.key});

  @override
  State<ReadyHomeRoleScreen> createState() => _ReadyHomeRoleScreenState();
}

class _ReadyHomeRoleScreenState extends State<ReadyHomeRoleScreen> {
  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final todayDrivers = ApnaRideReadyStore.instance.getTodayDriverCount();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Apna Ride'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Text(
                'आज Driver लॉगिन: $todayDrivers',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Apna Ride में आपका स्वागत है',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF134E4A),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Android और iPhone दोनों पर उपलब्ध • हिलसा व आसपास (~100 km Up-Down)',
              style: TextStyle(fontSize: 13.5, color: Color(0xFF475569)),
            ),
            const SizedBox(height: 18),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ReadyCustomerFlowScreen()),
                ).then((_) => setState(() {}));
              },
              icon: const Icon(Icons.person_pin_circle_rounded),
              label: const Text('Customer Login (सवारी बुक करें)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ReadyDriverFlowScreen()),
                ).then((_) => setState(() {}));
              },
              icon: const Icon(Icons.sports_motorsports_rounded),
              label: const Text('Driver Login (गाड़ी चलाएं)'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD97706),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'आने वाले वाहन (Coming Soon):',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'ये सभी गाड़ियाँ बाद में जुड़ेंगी — अभी Coming Soon में रखी गई हैं:',
              style: TextStyle(fontSize: 13, color: Color(0xFF475569)),
            ),
            const SizedBox(height: 10),
            ...kComingSoonVehicles.map((item) {
              return Card(
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFF1F5F9),
                    child: Icon(item.icon, color: const Color(0xFF334155)),
                  ),
                  title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(item.description),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF3C7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Coming Soon',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF92400E),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class ReadyCustomerFlowScreen extends StatefulWidget {
  const ReadyCustomerFlowScreen({super.key});

  @override
  State<ReadyCustomerFlowScreen> createState() => _ReadyCustomerFlowScreenState();
}

class _ReadyCustomerFlowScreenState extends State<ReadyCustomerFlowScreen> {
  final _phoneCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _pickupCtrl = TextEditingController();
  final _dropCtrl = TextEditingController();
  final _kmCtrl = TextEditingController(text: '10');

  bool _loggedIn = false;
  String _tripType = 'One-Way';
  String _vehicle = 'Bike';
  String _payment = 'Cash';
  String? _bookingSummary;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _otpCtrl.dispose();
    _nameCtrl.dispose();
    _pickupCtrl.dispose();
    _dropCtrl.dispose();
    _kmCtrl.dispose();
    super.dispose();
  }

  void _msg(String m) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  void _doCustomerLogin() {
    if (_phoneCtrl.text.trim().length < 10) {
      _msg('कृपया 10 अंकों का मोबाइल नंबर डालें।');
      return;
    }
    if (_otpCtrl.text.trim() != '1234') {
      _msg('टेस्ट के लिए OTP 1234 डालें।');
      return;
    }
    ApnaRideReadyStore.instance.addLogin(
      role: 'customer',
      name: _nameCtrl.text,
      phone: _phoneCtrl.text,
    );
    setState(() => _loggedIn = true);
    _msg('Customer Login सफल हुआ।');
  }

  void _setYourLocation() {
    setState(() {
      _pickupCtrl.text = 'Your Location (मौजूदा स्थान)';
    });
    _msg('Pickup में Your Location भर दी गई है। आप इसे बदल भी सकते हैं।');
  }

  double _calcFare() {
    double km = double.tryParse(_kmCtrl.text.trim()) ?? 1.0;
    if (km < 1.0) km = 1.0;
    if (km > 100.0) km = 100.0;
    final totalKm = _tripType == 'Up-Down' ? km * 2 : km;

    double base = 15;
    double perKm = 5.5;
    if (_vehicle == 'Auto') {
      base = 30;
      perKm = 11;
    } else if (_vehicle == 'E-Rickshaw') {
      base = 20;
      perKm = 8.5;
    }

    double fare = base + ((totalKm > 2 ? totalKm - 2 : 0) * perKm);
    if (_tripType == 'Up-Down') {
      fare = fare * 0.90;
    }
    return fare.roundToDouble();
  }

  void _bookRide() {
    if (_pickupCtrl.text.trim().isEmpty || _dropCtrl.text.trim().isEmpty) {
      _msg('कृपया Pickup और Drop लोकेशन डालें।');
      return;
    }
    final fare = _calcFare();
    setState(() {
      _bookingSummary =
          'रूट: ${_pickupCtrl.text.trim()} → ${_dropCtrl.text.trim()}\n'
          'सफर: $_tripType • वाहन: $_vehicle • पेमेंट: $_payment\n'
          'किराया: ₹${fare.toStringAsFixed(0)} • स्थिति: Ride Requested';
    });
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Customer Login & Ride')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: !_loggedIn
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _phoneCtrl,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    decoration: const InputDecoration(
                      labelText: 'मोबाइल नंबर (10 अंक)',
                      prefixText: '+91 ',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'आपका नाम',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _otpCtrl,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    decoration: const InputDecoration(
                      labelText: 'OTP (टेस्ट: 1234)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ElevatedButton(
                    onPressed: _doCustomerLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Customer Login करें'),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _pickupCtrl,
                    decoration: InputDecoration(
                      labelText: 'Pickup Location (यहाँ लिखें या Your Location लें)',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.my_location),
                        tooltip: 'Your Location',
                        onPressed: _setYourLocation,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ActionChip(
                      avatar: const Icon(Icons.gps_fixed, size: 18),
                      label: const Text('Your Location (खुद लें)'),
                      onPressed: _setYourLocation,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _dropCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Drop Location',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _kmCtrl,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'अनुमानित दूरी (km - एक तरफ)',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _tripType,
                          decoration: const InputDecoration(
                            labelText: 'सफर प्रकार',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'One-Way', child: Text('One-Way')),
                            DropdownMenuItem(value: 'Up-Down', child: Text('Up-Down')),
                          ],
                          onChanged: (v) {
                            if (v != null) setState(() => _tripType = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _vehicle,
                          decoration: const InputDecoration(
                            labelText: 'वाहन',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'Bike', child: Text('Bike')),
                            DropdownMenuItem(value: 'Auto', child: Text('Auto')),
                            DropdownMenuItem(value: 'E-Rickshaw', child: Text('E-Rickshaw')),
                          ],
                          onChanged: (v) {
                            if (v != null) setState(() => _vehicle = v);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _payment,
                    decoration: const InputDecoration(
                      labelText: 'पेमेंट माध्यम',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Cash', child: Text('Cash')),
                      DropdownMenuItem(value: 'UPI', child: Text('UPI')),
                      DropdownMenuItem(value: 'Online Payment', child: Text('Online Payment')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _payment = v);
                    },
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _bookRide,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text('Ride बुक करें • किराया ₹${_calcFare().toStringAsFixed(0)}'),
                  ),
                  if (_bookingSummary != null) ...[
                    const SizedBox(height: 16),
                    Card(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Text(_bookingSummary!, style: const TextStyle(height: 1.5)),
                      ),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}

class ReadyDriverFlowScreen extends StatefulWidget {
  const ReadyDriverFlowScreen({super.key});

  @override
  State<ReadyDriverFlowScreen> createState() => _ReadyDriverFlowScreenState();
}

class _ReadyDriverFlowScreenState extends State<ReadyDriverFlowScreen> {
  final _phoneCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _vehicleNoCtrl = TextEditingController();
  String _vehicleType = 'bike';

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _otpCtrl.dispose();
    _nameCtrl.dispose();
    _vehicleNoCtrl.dispose();
    super.dispose();
  }

  void _msg(String m) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  void _doDriverLogin() {
    if (_phoneCtrl.text.trim().length < 10) {
      _msg('कृपया 10 अंकों का मोबाइल नंबर डालें।');
      return;
    }
    if (_otpCtrl.text.trim() != '1234') {
      _msg('टेस्ट के लिए OTP 1234 डालें।');
      return;
    }
    if (_nameCtrl.text.trim().isEmpty || _vehicleNoCtrl.text.trim().isEmpty) {
      _msg('कृपया ड्राइवर का नाम और गाड़ी नंबर भरें।');
      return;
    }

  
         ApnaRideReadyStore.instance.addLogin(
        ReadyLoginRecord(
          role: 'driver',
          name: _nameCtrl.text.trim(),
          phone: _phoneCtrl.text.trim(),
          vehicleType: _vehicleType,
          vehicleNumber: _vehicleNoCtrl.text.trim(),
          loggedInAt: DateTime.now(),
        ),
      );
      _msg('ड्राइवर लॉगिन सेव हो गया।');
      }
      
