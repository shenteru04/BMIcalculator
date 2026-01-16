import 'package:flutter/material.dart';

class BMICalculator extends StatefulWidget {
  const BMICalculator({super.key});

  @override
  State<BMICalculator> createState() => _BMICalculatorState();
}

class _BMICalculatorState extends State<BMICalculator> {
  String name = '';
  double height = 165;
  double weight = 65;
  double? bmi;
  String weightRange = '';
  final _nameController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  // List to store BMI history
  final List<Map<String, String>> bmiHistory = [];

  void calculateBMI() {
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a name before calculating.')),
      );
      return;
    }

    final heightInMeters = height / 100;
    final bmiValue = weight / (heightInMeters * heightInMeters);
    final minWeight = (18.5 * heightInMeters * heightInMeters).toStringAsFixed(0);
    final maxWeight = (25 * heightInMeters * heightInMeters).toStringAsFixed(0);

    setState(() {
      bmi = double.parse(bmiValue.toStringAsFixed(1));
      weightRange = '$minWeight - $maxWeight';

      // Save the BMI result to history
      bmiHistory.insert(0, {
        'name': name,
        'bmi': bmi!.toString(),
        'category': getBMICategory(bmi!),
        'date': DateTime.now().toLocal().toString().split('.')[0],
      });
    });
  }

  String getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi >= 18.5 && bmi < 25) return 'Normal';
    if (bmi >= 25 && bmi < 30) return 'Overweight';
    return 'Obese';
  }

  void showHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('BMI History'),
          content: bmiHistory.isEmpty
              ? const Text('No history available.')
              : SizedBox(
                  width: double.maxFinite,
                  height: 300,
                  child: ListView.builder(
                    itemCount: bmiHistory.length,
                    itemBuilder: (context, index) {
                      final entry = bmiHistory[index];
                      return ListTile(
                        leading: const Icon(Icons.history, color: Colors.red),
                        title: Text('${entry['name']} - BMI: ${entry['bmi']}'),
                        subtitle: Text('Category: ${entry['category']} \nDate: ${entry['date']}'),
                      );
                    },
                  ),
                ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void recalculate() {
    setState(() {
      name = '';
      height = 165;
      weight = 65;
      bmi = null;
      weightRange = '';

      // Clear controllers
      _nameController.clear();
      _heightController.clear();
      _weightController.clear();
    });
  }

  Widget _buildResultsSection() {
  return Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.blue.shade100, Colors.blue.shade300],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(16),
      boxShadow: const [
        BoxShadow(
          color: Colors.black26,
          blurRadius: 10,
          offset: Offset(4, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Results',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'BMI: ${bmi?.toStringAsFixed(1) ?? 'N/A'}',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Category: ${bmi != null ? getBMICategory(bmi!) : 'N/A'}',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Healthy Weight Range: $weightRange kg',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(2, 2),
              ),
            ],
          ),
          child: const Text(
            'Note: BMI is a general indicator. For a personalized health assessment, consult a healthcare provider.',
            style: TextStyle(
              fontSize: 14,
              fontStyle: FontStyle.italic,
              color: Colors.black54,
            ),
          ),
        ),
      ],
    ),
  );
}


@override
Widget build(BuildContext context) {
  return Scaffold(
    body: Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: SizedBox(
            width: double.infinity, // Full width
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/background.jpg'), // Path to your background image
                  fit: BoxFit.cover, // Ensure the image covers the full screen
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.7), // Semi-transparent color
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                        child: const Text(
                          'BMI CALCULATOR',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: recalculate,
                        icon: const Icon(Icons.refresh, color: Colors.white),
                        label: const Text('REFRESH', style: TextStyle(color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          return constraints.maxWidth > 600
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(child: _buildInputSection()),
                                    const SizedBox(width: 32),
                                    if (bmi != null) Expanded(child: _buildResultsSection()),
                                  ],
                                )
                              : Column(
                                  children: [
                                    _buildInputSection(),
                                    if (bmi != null) ...[
                                      const SizedBox(height: 32),
                                      _buildResultsSection(),
                                    ],
                                  ],
                                );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}




  Widget _buildInputSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Enter Name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            onChanged: (value) => setState(() => name = value),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _heightController,
            decoration: const InputDecoration(
              labelText: 'Enter Height in CM',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.height),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) => setState(() => height = double.tryParse(value) ?? 165),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _weightController,
            decoration: const InputDecoration(
              labelText: 'Enter Weight in KG',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.fitness_center),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            keyboardType: TextInputType.number,
            onChanged: (value) => setState(() => weight = double.tryParse(value) ?? 65),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: calculateBMI,
                icon: const Icon(Icons.calculate, color: Colors.white),
                label: const Text('CALCULATE', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: showHistoryDialog,
                icon: const Icon(Icons.history, color: Colors.white),
                label: const Text('HISTORY', style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
