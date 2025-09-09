import "package:flutter/cupertino.dart";
import 'package:flutter/foundation.dart';

class CurrencyConverterCupertinoPage extends StatefulWidget{
  const CurrencyConverterCupertinoPage({super.key});

  @override
  State<CurrencyConverterCupertinoPage> createState() => _CurrencyConverterCupertinoPageState();
}

class _CurrencyConverterCupertinoPageState extends State<CurrencyConverterCupertinoPage>{

  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  void convert() {
    //debug -- release -- profile
    if(kDebugMode){
      // print("button clicked");
      //print(textEditingController);
      setState(() {
        result = double.parse(textEditingController.text) * 80;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGrey2,
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: CupertinoColors.systemGrey2,
        middle: Text("Currency Converter"),
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'INR ${result != 0 ? result.toStringAsFixed(3) : result.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 55,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 255, 255, 255)
                ),
              ),
              CupertinoTextField(
                controller: textEditingController,
                style: const TextStyle(
                  color: CupertinoColors.black
                ),
                decoration: BoxDecoration(
                  border: Border.all(),
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                placeholder: "Please enter amount in USD",
                prefix: const Icon(CupertinoIcons.money_dollar),
                keyboardType: const TextInputType.numberWithOptions(
                  signed: true,
                  decimal: true
                ),
              ),
              const SizedBox(height: 10,),
              CupertinoButton(
                onPressed: convert,
                color: CupertinoColors.black,
                child: const Text("Convert")
              ),
            ],
          ),
        )
      ),
    );   
  }
}