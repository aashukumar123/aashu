import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CalculatorView extends StatefulWidget {
  const CalculatorView({super.key});

  @override
  State<CalculatorView> createState() => _CalculatorViewState();
}

class _CalculatorViewState extends State<CalculatorView> {
  int x = 0;
  int y = 0;
  num z = 0;

  final displayOneController =
      TextEditingController(); // x ko kese pata chalega ki kis mai pass karna hai ...  jaha state intatilise ho rahi ho waha hum value de sakte hai// hum build ke ander de sakte hai ..build ke ander hum anhi diya ja sakta hai to humm....ye kar sakte hai.  ki hum ek method overridde karege..override initState method

  final displayTwoController = TextEditingController();
  @override
  void initState() {
    super.initState();
    displayOneController.text = x.toString();
    displayTwoController.text = y.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        children: [
          CalculatorDisplay(
            hint: "Enter first Number",
            controller: displayOneController,
          ),

          ///wrap with widget//  controller exit nahi karta hai to bana prega..
          const SizedBox(height: 30), //use as a gap betwwn two input
          CalculatorDisplay(
            hint: "Enter second Number",
            controller: displayTwoController,
          ),
          const SizedBox(height: 30),
          Text(
            z.toString(),
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween, //space between button//
            children: [
              FloatingActionButton(
                ///jab bhi ui mai change dikhna ho to use kro setstate();
                onPressed: () {
                  setState(() {
                    z =
                        num.tryParse(displayOneController.text)! /
                        num.tryParse(displayTwoController.text)!;
                  });
                },
                child: const Icon(CupertinoIcons.divide),
              ),
              FloatingActionButton(
                onPressed: () {
                   setState(() {
                    z =
                        num.tryParse(displayOneController.text)! *
                        num.tryParse(displayTwoController.text)!;
                  });
                },
                child: const Icon(CupertinoIcons.multiply),
              ),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    z =
                        num.tryParse(displayOneController.text)! -
                        num.tryParse(displayTwoController.text)!;
                  });
                },
                child: const Icon(CupertinoIcons.minus),
              ),
              FloatingActionButton(
                onPressed: () {
                  setState(() {
                    z =
                        num.tryParse(displayOneController.text)! +
                        num.tryParse(displayTwoController.text)!;
                  });
                },
                child: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 10),
          FloatingActionButton.extended(
            onPressed: () {
              setState(() {
                x = 0;
                y = 0;
                z = 0;
                displayOneController.clear();
                displayTwoController.clear(); ///jo bhi karna hai displayonecontroller ke through hoga..not x ,y
              });
            },
            label: const Text("Clear"),
          ),
        ],
      ),
    );
  }
}

class CalculatorDisplay extends StatelessWidget {
  const CalculatorDisplay({
    super.key,
    this.hint = "Enter a number",
    required this.controller,
  });

  ///dena prega to required hai...
  final String? hint; //ye null ho sakta hai//
  final TextEditingController controller; // es mai dena hi parega
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      autofocus: true,
      decoration: InputDecoration(
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black, width: 3.0),
          borderRadius: BorderRadius.circular(10),
        ),

        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black, width: 3.0),
          borderRadius: BorderRadius.circular(10),
        ),
        hintText: hint,
        hintStyle: TextStyle(color: Colors.black),
      ),
    );
  }
}
