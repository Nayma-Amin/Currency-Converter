import 'package:flutter/cupertino.dart';

class CurrencyConverterCupertinoHome extends StatefulWidget {
  const CurrencyConverterCupertinoHome({super.key});

  @override
  State<CurrencyConverterCupertinoHome> createState() =>
      _CurrencyConverterCupertinoHomeState();
}

class _CurrencyConverterCupertinoHomeState
    extends State<CurrencyConverterCupertinoHome> {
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
    return CupertinoPageScaffold(
      backgroundColor: const Color.fromARGB(255, 0, 121, 107),
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          'Currency Converter',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: CupertinoColors.white,
          ),
        ),
        backgroundColor: Color.fromARGB(255, 0, 77, 64),
      ),
      child: Center(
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
                  color: CupertinoColors.white,
                ),
              ),

              CupertinoTextField(
                controller: usdController,
                style: TextStyle(color: const Color.fromARGB(115, 0, 0, 0)),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: CupertinoColors.white,
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(20.0)),
                  color: const Color.fromARGB(255, 100, 255, 218),
                ), 
                placeholder: 'Enter the Amount in USD',
                prefix: const Icon(CupertinoIcons.money_dollar,
                    color: Color.fromARGB(97, 0, 0, 0)),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                keyboardAppearance: Brightness.dark,
              ),
              const SizedBox(height: 20.0),
              CupertinoButton(
                onPressed: convert,
                color: const Color.fromARGB(255, 27, 94, 32),
                
                child: const Text(
                  'Convert',
                  style: TextStyle(fontSize: 20, color: CupertinoColors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
