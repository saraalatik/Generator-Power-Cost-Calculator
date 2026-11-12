
import 'package:flutter/material.dart';

void main() {
  runApp(const PowerCostApp());
}

class AppColors {
  static const navy = Color(0xFF173B67);
  static const blue = Color(0xFF3984F5);
  static const lightBlue = Color(0xFF75B8F5);
  static const teal = Color(0xFF20A99B);
  static const background = Color(0xFFF1F5F9);
  static const white = Colors.white;
  static const gray = Color(0xFFD5DDE8);
  static const green = Color(0xFF21834A);
  static const lightGreen = Color(0xFFE7F5EB);
}

class PowerCostApp extends StatelessWidget {
  const PowerCostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Power Cost Calculator',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.navy,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ampsController = TextEditingController();
  final priceController = TextEditingController();
  final edlHoursController = TextEditingController();
  final loadController = TextEditingController();

  // Demo rates: replace with actual project rates.
  static const double edlRatePerKwh = 0.10;
  static const double solarRatePerKwh = 0.04;

  double? generatorCost;
  double? edlCost;
  double? solarCost;

  String cheapest = '';
  double savings = 0;

  void calculateCosts() {
    final amps = double.tryParse(ampsController.text);
    final price = double.tryParse(priceController.text);
    final edlHours = double.tryParse(edlHoursController.text);
    final load = double.tryParse(loadController.text);

    if (amps == null ||
        price == null ||
        edlHours == null ||
        load == null ||
        amps <= 0 ||
        price <= 0 ||
        edlHours < 0 ||
        edlHours > 24 ||
        load <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid values.'),
        ),
      );
      return;
    }

    // Demonstration formulas only.
    final generator = amps * price;

    final dailyEnergy = (load / 1000) * 30;

    final edl =
        dailyEnergy * edlHours * edlRatePerKwh;

    final solar =
        dailyEnergy * (24 - edlHours) * solarRatePerKwh;

    final results = {
      'Generator': generator,
      'EDL': edl,
      'Solar / UPS': solar,
    };

    final cheapestEntry = results.entries.reduce(
      (a, b) => a.value <= b.value ? a : b,
    );

   final highestCost = results.values.reduce(
  (a, b) => a >= b ? a : b,
);

    setState(() {
      generatorCost = generator;
      edlCost = edl;
      solarCost = solar;
      cheapest = cheapestEntry.key;
      savings = highestCost - cheapestEntry.value;
    });
  }

  Widget inputField({
    required String hint,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
          decimal: true,
        ),
        decoration: InputDecoration(
          prefixIcon: Icon(
            icon,
            color: AppColors.navy,
          ),
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF718096),
          ),
          filled: true,
          fillColor: AppColors.white,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 18,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: AppColors.gray,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: AppColors.gray,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: AppColors.blue,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }

  Widget resultCard({
    required String title,
    required double? cost,
    required Color color,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(
          vertical: 17,
          horizontal: 5,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(17),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.18),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 34,
              color: AppColors.white,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 10),
            FittedBox(
              child: Text(
                cost == null
                    ? '--'
                    : '\$${cost.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    ampsController.dispose();
    priceController.dispose();
    edlHoursController.dispose();
    loadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  20, 35, 20, 35,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.navy,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(35),
                    bottomRight: Radius.circular(35),
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.electric_bolt,
                      size: 65,
                      color: AppColors.lightBlue,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Power Cost Calculator',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Compare your electricity costs',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              // INPUT SECTION
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(
                          Icons.calculate,
                          color: AppColors.navy,
                          size: 28,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Enter Your Information',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: AppColors.navy,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    inputField(
                      hint: 'Generator amps',
                      controller: ampsController,
                      icon: Icons.electrical_services,
                    ),

                    inputField(
                      hint: 'Price per amp',
                      controller: priceController,
                      icon: Icons.attach_money,
                    ),

                    inputField(
                      hint: 'EDL hours / day',
                      controller: edlHoursController,
                      icon: Icons.access_time,
                    ),

                    inputField(
                      hint: 'Load (W)',
                      controller: loadController,
                      icon: Icons.bolt,
                    ),

                    const SizedBox(height: 8),

                    // CALCULATE BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton.icon(
                        onPressed: calculateCosts,
                        icon: const Icon(
                          Icons.calculate,
                          color: Colors.white,
                        ),
                        label: const Text(
                          'Calculate',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // RESULTS TITLE
                    Row(
                      children: const [
                        Icon(
                          Icons.bar_chart,
                          color: AppColors.navy,
                          size: 30,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Results',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: AppColors.navy,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // RESULT CARDS
                    Row(
                      children: [
                        resultCard(
                          title: 'Generator',
                          cost: generatorCost,
                          color: AppColors.navy,
                          icon: Icons.electrical_services,
                        ),
                        resultCard(
                          title: 'EDL',
                          cost: edlCost,
                          color: AppColors.blue,
                          icon: Icons.electric_bolt,
                        ),
                        resultCard(
                          title: 'Solar / UPS',
                          cost: solarCost,
                          color: AppColors.teal,
                          icon: Icons.solar_power,
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // CHEAPEST OPTION
                    if (generatorCost != null)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: AppColors.lightGreen,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: AppColors.green,
                            width: 1.3,
                          ),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.emoji_events,
                              size: 42,
                              color: AppColors.green,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Cheapest Option',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: AppColors.navy,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              cheapest,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                color: AppColors.green,
                              ),
                            ),
                            const Divider(height: 25),
                            Text(
                              'You can save: \$${savings.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.green,
                              ),
                            ),
                          ],
                        ),
                      ),

                    const SizedBox(height: 25),

                    const Center(
                      child: Text(
                        'Smarter Choices. Lower Bills.',
                        style: TextStyle(
                          color: AppColors.navy,
                          fontSize: 15,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
