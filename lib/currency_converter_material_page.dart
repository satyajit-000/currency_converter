 import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<StatefulWidget> createState() => _CurrencyConverterState();
}

class _CurrencyConverterState extends State<CurrencyConverterMaterialPage> {

  final conversionFactor = 94.40;
  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    textEditingController.dispose();
    super.dispose();
  }

  void convert() {
    if(textEditingController.text.isNotEmpty) {
      result = double.parse(textEditingController.text) * conversionFactor;
      setState(() {});
    } else if (result != 0) {
      result = 0;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    const borderRadius = BorderRadius.all(Radius.circular(10));
    const border = OutlineInputBorder(
        borderSide: BorderSide(
            color: Colors.black,
            width: 2.0,
            style: BorderStyle.solid,
            strokeAlign: BorderSide.strokeAlignOutside
        ),
        borderRadius: borderRadius,
    );
    const containerPadding = EdgeInsetsGeometry.all(10.0);
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: const Text(
            'Currency converter',
          style: TextStyle(
            color: Colors.white
          ),
        ),
      ),
      body: Center(
        child:
            Container(
              padding: containerPadding,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '₹${result.toStringAsFixed(result != 0 ? 2 : 0)}',
                    style: TextStyle(
                        fontSize: 55,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 255, 255, 255)
                    ),
                  ),
                  TextField(
                    controller: textEditingController,
                    style: const TextStyle(
                      color: Colors.black,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Please enter the amount in USD',
                      hintStyle: TextStyle(
                          color: Colors.black
                      ),
                      prefixIcon: Icon(Icons.monetization_on_outlined),
                      prefixIconColor: Colors.black,
                      filled: true,
                      fillColor: Colors.white,
                      focusedBorder: border,
                      enabledBorder: border,
                    ),
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                  const SizedBox(height: 10,),
                  ElevatedButton(
                    onPressed: textEditingController.text.isEmpty ? convert : convert,
                    style: ElevatedButton.styleFrom(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: borderRadius,
                      ),
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Convert'),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}
