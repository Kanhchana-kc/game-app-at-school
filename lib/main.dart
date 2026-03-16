// import 'package:flutter/material.dart';
// import 'screens/home_page.dart'; // import your HomePage widget

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'POS Demo App',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const HomePage(), // entry point of app
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'dart:math';

// void main() {
//   runApp(CalculatorApp());
// }

// class CalculatorApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.dark(),
//       home: CalculatorScreen(),
//     );
//   }
// }

// class CalculatorScreen extends StatefulWidget {
//   @override
//   _CalculatorScreenState createState() => _CalculatorScreenState();
// }

// class _CalculatorScreenState extends State<CalculatorScreen> {
//   String n1 = "", n2 = "", op = "";
//   String displayText = "0";

//   void onNumberPress(String value) {
//     setState(() {
//       if (displayText == "0") {
//         displayText = value;
     
//         displayText += value;
//       }
//     });
//   }

//   void onOperatorPress(String operator) {
//     setState(() {
//       n1 = displayText;
//       op = operator;
//       displayText = "0";
//     });
//   }

//   void onEqualPress() {
//     setState(() {
//       n2 = displayText;
//       double num1 = double.parse(n1);
//       double num2 = double.parse(n2);
//       double result = 0.0;

//       switch (op) {
//         case "+":
//           result = num1 + num2;
//           break;
//         case "-":
//           result = num1 - num2;
//           break;
//         case "*":
//           result = num1 * num2;
//           break;
//         case "/":
//           result = num2 != 0 ? num1 / num2 : 0;
//           break;
//         case "^":
//           result = pow(num1, num2).toDouble();
//           break;
//       }

//       displayText = result.toString();
//     });
//   }

//   void onSquareRootPress() {
//     setState(() {
//       double num = double.parse(displayText);
//       displayText = sqrt(num).toString();
//     });
//   }

//   void onPercentagePress() {
//     setState(() {
//       double num = double.parse(displayText);
//       displayText = (num / 100).toString();
//     });
//   }

//   void onDotPress() {
//     setState(() {
//       if (!displayText.contains(".")) {
//         displayText += ".";
//       }
//     });
//   }

//   void onClearPress() {
//     setState(() {
//       if (displayText.length > 1) {
//         displayText = displayText.substring(0, displayText.length - 1);
//       } else {
//         displayText = "0";
//       }
//     });
//   }

//   Widget buildButton(String text, Color color, Function() onPressed) {
//     return Expanded(
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: color,
//           padding: EdgeInsets.all(20),
//         ),
//         child: Text(text, style: TextStyle(fontSize: 24)),
//       ),
//     );
//   }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Flutter Calculator")),
//       body: Column(
//         children: [
//           Expanded(
//             child: Container(
//               alignment: Alignment.bottomRight,
//               padding: EdgeInsets.all(20),
//               child: Text(
//                 displayText,
//                 style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
//               ),
//             ),
//           ),
//           Row(
//             children: [
//               buildButton("7", Colors.grey, () => onNumberPress("7")),
//               buildButton("8", Colors.grey, () => onNumberPress("8")),
//               buildButton("9", Colors.grey, () => onNumberPress("9")),
//               buildButton("/", Colors.orange, () => onOperatorPress("/")),
//             ],
//           ),
//           Row(
//             children: [
//               buildButton("4", Colors.grey, () => onNumberPress("4")),
//               buildButton("5", Colors.grey, () => onNumberPress("5")),
//               buildButton("6", Colors.grey, () => onNumberPress("6")),
//               buildButton("*", Colors.orange, () => onOperatorPress("*")),
//             ],
//           ),
//           Row(
//             children: [
//               buildButton("1", Colors.grey, () => onNumberPress("1")),
//               buildButton("2", Colors.grey, () => onNumberPress("2")),
//               buildButton("3", Colors.grey, () => onNumberPress("3")),
//               buildButton("-", Colors.orange, () => onOperatorPress("-")),
//             ],
//           ),
//           Row(
//             children: [
//               buildButton("0", Colors.grey, () => onNumberPress("0")),
//               buildButton(".", Colors.grey, onDotPress),
//               buildButton("=", Colors.green, onEqualPress),
//               buildButton("+", Colors.orange, () => onOperatorPress("+")),
//             ],
//           ),
//           Row(
//             children: [
//               buildButton("^", Colors.blue, () => onOperatorPress("^")),
//               buildButton("√", Colors.blue, onSquareRootPress),
//               buildButton("%", Colors.purple, onPercentagePress),
//               buildButton("C", Colors.red, onClearPress),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
