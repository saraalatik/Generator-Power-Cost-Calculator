import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'cost_calculator.dart';
import 'header_widget.dart';
import 'input_field.dart';
import 'result_card.dart';
import 'cheapest_option.dart';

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
        const SnackBar(content: Text('Please enter valid values.')),
      );
      return;
    }

    final result = CostCalculator.calculate(
      amps: amps,
      price: price,
      edlHours: edlHours,
      load: load,
    );
    setState(() {
      generatorCost = result.generator;
      edlCost = result.edl;
      solarCost = result.solar;
      cheapest = result.cheapest;
      savings = result.savings;
    });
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
              const HeaderWidget(),

              // INPUT SECTION
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.calculate, color: AppColors.navy, size: 28),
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

                    InputField(
                      hint: 'Generator amps',
                      controller: ampsController,
                      icon: Icons.electrical_services,
                    ),

                    InputField(
                      hint: 'Price per amp',
                      controller: priceController,
                      icon: Icons.attach_money,
                    ),

                    InputField(
                      hint: 'EDL hours / day',
                      controller: edlHoursController,
                      icon: Icons.access_time,
                    ),

                    InputField(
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
                        icon: const Icon(Icons.calculate, color: Colors.white),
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
                        Icon(Icons.bar_chart, color: AppColors.navy, size: 30),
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
                        ResultCard(
                          title: 'Generator',
                          cost: generatorCost,
                          color: AppColors.navy,
                          icon: Icons.electrical_services,
                        ),
                        ResultCard(
                          title: 'EDL',
                          cost: edlCost,
                          color: AppColors.blue,
                          icon: Icons.electric_bolt,
                        ),
                        ResultCard(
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
                      CheapestOption(cheapest: cheapest, savings: savings),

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
