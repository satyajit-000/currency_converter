import 'package:flutter/cupertino.dart';

class CurrencyConverterCupertinoPage extends StatefulWidget {
  const CurrencyConverterCupertinoPage({super.key});

  @override
  State<CurrencyConverterCupertinoPage> createState() => _CurrencyConverterCupertinoPageState();
}

class _CurrencyConverterCupertinoPageState extends State<CurrencyConverterCupertinoPage> {

  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  void convert() {
    if (textEditingController.text.isNotEmpty) {
      result = double.parse(textEditingController.text) * 91;
      setState(() {});
    } else if (result != 0) {
      result = 0;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    // const borderRadius = BorderRadius.all(Radius.circular(10));
    // const border = OutlineInputBorder(
    //   borderSide: BorderSide(
    //       color: Colors.black,
    //       width: 2.0,
    //       style: BorderStyle.solid,
    //       strokeAlign: BorderSide.strokeAlignOutside
    //   ),
    //   borderRadius: borderRadius,
    // );
    const containerPadding = EdgeInsetsGeometry.all(10.0);
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGreen,
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: CupertinoColors.systemGrey3,
        middle: Text(
          'Currency converter',
          style: TextStyle(
              color: CupertinoColors.white
          ),
        ),
      ),
      child: Center(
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
              CupertinoTextField(
                controller: textEditingController,
                style: const TextStyle(
                  color: CupertinoColors.black,
                ),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(5),
                ),
                placeholder: 'Please enter the amount in USD',
                prefix: const Icon(CupertinoIcons.money_dollar),
                keyboardType: TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              const SizedBox(height: 10,),
              CupertinoButton(
                onPressed: convert,
                color: CupertinoColors.black,
                // style: ElevatedButton.styleFrom(
                //   elevation: 10,
                //   shape: RoundedRectangleBorder(
                //     borderRadius: borderRadius,
                //   ),
                //   backgroundColor: CupertinoColors.black,
                //   foregroundColor: CupertinoColors.white,
                //   minimumSize: const Size(double.infinity, 50),
                // ),
                child: const Text('Convert'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
