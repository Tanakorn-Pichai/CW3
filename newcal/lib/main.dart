import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'New Cal',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String Num1 = "";
  String Num2 = "";
  String operator = "";
  String display = "0";

  Widget calcBtn(String TextBtn, VoidCallback onPressedBTN) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: FloatingActionButton(
        onPressed: onPressedBTN,
        child: Text(TextBtn),
      ),
    );
  }

  void pressNumber(String value) {
    setState(() {
      if (operator.isEmpty) {
        Num1 += value;
        display = Num1;
      } else {
        Num2 += value;
        display = Num2;
      }
    });
  }

  void pressOperator(String op) {
    setState(() {
      operator = op;
    });
  }

  void clear() {
    setState(() {
      Num1 = "";
      Num2 = "";
      operator = "";
      display = "0";
    });
  }

  void calculate() {
    if (Num1.isEmpty || Num2.isEmpty || operator.isEmpty) return;
    double n1 = double.parse(Num1);
    double n2 = double.parse(Num2);
    double result = 0;

    switch (operator) {
      case "+":
        result = n1 + n2;
        break;
      case "-":
        result = n1 - n2;
        break;
      case "*":
        result = n1 * n2;
        break;
      case "/":
        result = n1 / n2;
        break;
    }
    setState(() {
      display = result.toString();
      Num1 = result.toString();
      Num2 = "";
      operator = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("NEW CAL")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(display, style: TextStyle(fontSize: 50, color: Colors.red)),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calcBtn("7", () => pressNumber("7")),
                calcBtn("8", () => pressNumber("8")),
                calcBtn("9", () => pressNumber("9")),
                calcBtn("+", () => pressOperator("+")),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calcBtn("4", () => pressNumber("4")),
                calcBtn("5", () => pressNumber("5")),
                calcBtn("6", () => pressNumber("6")),
                calcBtn("-", () => pressOperator("-")),
              ],
            ),

            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calcBtn("1", () => pressNumber("1")),
                calcBtn("2", () => pressNumber("2")),
                calcBtn("3", () => pressNumber("3")),
                calcBtn("*", () => pressOperator("*")),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                calcBtn("0", () => pressNumber("0")),
                calcBtn("C", () => clear()),
                calcBtn("=", () => calculate()),
                calcBtn("/", () => pressOperator("/")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
