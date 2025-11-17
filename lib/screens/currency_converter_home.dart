import 'package:flutter/material.dart';

class CurrencyConverterHome extends StatefulWidget {
  const CurrencyConverterHome({super.key});

  @override
  State<CurrencyConverterHome> createState() => _CurrencyConverterState();
}

class _CurrencyConverterState extends State<CurrencyConverterHome> {
  double result = 0;

  final TextEditingController usdController = TextEditingController();

  void convert() {
    result = (double.parse(usdController.text) * 122);
    setState(() {});
  }

  @override
  void dispose() {
    usdController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.white54,
        width: 2.0,
        style: BorderStyle.solid,
        strokeAlign: BorderSide.strokeAlignInside,
      ),
      borderRadius: BorderRadius.all(Radius.circular(20.0)),
    );

    return Scaffold(
      backgroundColor: Colors.teal.shade700,
      appBar: AppBar(
        title: const Text(
          'Currency Converter',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal.shade900,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'BDT ${result != 0 ? result.toStringAsFixed(4) : result.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              TextField(
                controller: usdController,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: 'Enter the Amount in USD',
                  hintStyle: const TextStyle(color: Colors.black45),
                  prefixIcon: Icon(
                    Icons.monetization_on_outlined,
                    color: Colors.black38,
                  ),
                  filled: true,
                  fillColor: Colors.tealAccent,
                  focusedBorder: border,
                  enabledBorder: border,
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                keyboardAppearance: Brightness.dark,
              ),
              const SizedBox(height: 20.0),
              TextButton(
                onPressed: convert,
                style: TextButton.styleFrom(
                  backgroundColor: Colors.green.shade900,
                  foregroundColor: Colors.green.shade50,
                  fixedSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                child: const Text(
                  'Convert',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
