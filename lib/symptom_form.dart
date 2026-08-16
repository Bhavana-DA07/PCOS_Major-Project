
import 'package:flutter/material.dart';
import 'package:pcos_detector/result_screen.dart';
import 'api_service.dart';
import 'result_screen.dart';

class SymptomForm extends StatefulWidget {
  const SymptomForm({super.key});
  @override
  State<SymptomForm> createState() => _SymptomFormState();
}

class _SymptomFormState extends State<SymptomForm> {
  final _formKey = GlobalKey<FormState>();
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _cycleLengthController = TextEditingController();

  int _weightGain = 0;
  int _excessHair = 0;
  int _skinDarkening = 0;
  int _hairLoss = 0;
  int _acne = 0;
  int _cycleType = 2;
  int _fastFood = 0;
  int _exercise = 0;

  Widget _yesNoButton(String label, int value, Function(int) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Row(
          children: [
            ElevatedButton(
              onPressed: () => setState(() => onChanged(1)),
              style: ElevatedButton.styleFrom(
                backgroundColor: value == 1 ? Colors.pink.shade400 : Colors.grey.shade300,
                foregroundColor: value == 1 ? Colors.white : Colors.black,
              ),
              child: const Text('Yes'),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () => setState(() => onChanged(0)),
              style: ElevatedButton.styleFrom(
                backgroundColor: value == 0 ? Colors.pink.shade400 : Colors.grey.shade300,
                foregroundColor: value == 0 ? Colors.white : Colors.black,
              ),
              child: const Text('No'),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _cycleTypeButton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Cycle Type', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Row(
          children: [
            ElevatedButton(
              onPressed: () => setState(() => _cycleType = 2),
              style: ElevatedButton.styleFrom(
                backgroundColor: _cycleType == 2 ? Colors.pink.shade400 : Colors.grey.shade300,
                foregroundColor: _cycleType == 2 ? Colors.white : Colors.black,
              ),
              child: const Text('Regular'),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () => setState(() => _cycleType = 4),
              style: ElevatedButton.styleFrom(
                backgroundColor: _cycleType == 4 ? Colors.pink.shade400 : Colors.grey.shade300,
                foregroundColor: _cycleType == 4 ? Colors.white : Colors.black,
              ),
              child: const Text('Irregular'),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _numberField(String label, TextEditingController controller) {
    return Column(
      children: [
        TextFormField(
          controller: controller,
          decoration: InputDecoration(labelText: label),
          keyboardType: TextInputType.number,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'This field is required';
            }
            if (double.tryParse(value) == null) {
              return 'Enter a valid number';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter Symptoms'),
        backgroundColor: Colors.pink.shade300,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _numberField('1. Age', _ageController),
              _numberField('2. Weight (kg)', _weightController),
              _numberField('3. Height (cm)', _heightController),
              _yesNoButton('4. Weight Gain', _weightGain, (v) => _weightGain = v),
              _yesNoButton('5. Excess Hair Growth', _excessHair, (v) => _excessHair = v),
              _yesNoButton('6. Skin Darkening', _skinDarkening, (v) => _skinDarkening = v),
              _yesNoButton('7. Hair Loss', _hairLoss, (v) => _hairLoss = v),
              _yesNoButton('8. Pimples/Acne', _acne, (v) => _acne = v),
              _cycleTypeButton(),
              _numberField('10. Cycle Length (days)', _cycleLengthController),
              _yesNoButton('11. Fast Food', _fastFood, (v) => _fastFood = v),
              _yesNoButton('12. Exercise', _exercise, (v) => _exercise = v),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
if (_formKey.currentState!.validate()) {
  double weight = double.tryParse(_weightController.text) ?? 0;
  double heightCm = double.tryParse(_heightController.text) ?? 1;
  double heightM = heightCm / 100;
  double bmi = weight / (heightM * heightM);

  Map<String, dynamic> inputData = {
    "age": double.tryParse(_ageController.text),
    "weight": weight,
    "height": heightCm,
    "cycle_type": _cycleType,
    "cycle_length": double.tryParse(_cycleLengthController.text),
    "weight_gain": _weightGain,
    "excess_hair_growth": _excessHair,
    "skin_darkening": _skinDarkening,
    "hair_loss": _hairLoss,
    "pimples_acne": _acne,
    "fast_food": _fastFood,
    "exercise": _exercise,
  };

  // Call API
  final result = await ApiService.predictPCOS(inputData);
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => ResultScreen(result:result),
    ),
  );

                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink.shade400,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Check for PCOS', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
