import 'dart:ui';
import 'package:flutter_glow/flutter_glow.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController textcontroller1 = TextEditingController();
  TextEditingController textcontroller2 = TextEditingController();
  List<String> items = ['+', '-', '*', '/'];
  String? selectedItem = '+';
  List<String> items1 = ['Base 2', 'Base 10', 'Base 8', 'Base 16'];
  String? selectedItem1 = 'Base 10';
  List<String> items2 = ['Base 2', 'Base 10', 'Base 8', 'Base 16'];
  String? selectedItem2 = 'Base 10';
  String answer = ' ';
  int num11 = 0;
  int num22 = 0;
  int answertemp2 = 0;
  double answertemp = 0;
  String binaryanswer = "";
  String octalanswer = "";
  String hexaanswer = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        centerTitle: true,
        title: const GlowText(
          'MultiBase Calculator',
          glowColor: Color.fromARGB(255, 0, 0, 0),
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
            fontSize: 28.0,
          ),
        ),
        flexibleSpace: ClipRect(
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: const AssetImage('assest/1.jpg'),
                fit: BoxFit.fitWidth,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.7),
                  BlendMode.dstATop,
                ),
                alignment: Alignment.center,
              ),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
              child: Container(color: Colors.black.withOpacity(0.0)),
            ),
          ),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assest/2.jpg', fit: BoxFit.cover),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 3, sigmaY: 2),
            child: Container(color: Colors.black.withOpacity(0.5)),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(1.0),
                          child: selection1(),
                        ),
                        const Text("1st number base"),
                      ],
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(1.0),
                          child: selection2(),
                        ),
                        const Text("2nd number base"),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Container(
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    color: Color.fromARGB(92, 96, 165, 243),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: Selection(),
                  ),
                ),
                const SizedBox(height: 20),
                Form(
                  key: _formKey,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: 70,
                          width: 175,
                          child: TextFormField(
                            style: const TextStyle(fontSize: 22.0),
                            keyboardType: getTextInputType(selectedItem1!),
                            textAlign: TextAlign.center,
                            decoration: const InputDecoration(
                              hintText: "First number",
                              hintStyle: TextStyle(fontSize: 18.0),
                              filled: true,
                            ),
                            validator: (value) {
                              return HelpValidator.number1(
                                value!,
                                selectedItem1!,
                              );
                            },
                            maxLines: 1,
                            controller: textcontroller1,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          height: 70,
                          width: 175,
                          child: TextFormField(
                            style: const TextStyle(fontSize: 22.0),
                            keyboardType: getTextInputType(selectedItem2!),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            decoration: const InputDecoration(
                              hintStyle: TextStyle(fontSize: 18.0),
                              hintText: "Second number",
                              filled: true,
                            ),
                            validator: (value2) {
                              return HelpValidator2.number2(
                                value2!,
                                selectedItem2!,
                              );
                            },
                            controller: textcontroller2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      child: const Padding(
                        padding: EdgeInsets.all(9.0),
                        child: Text(
                          "Calculate",
                          style: TextStyle(fontSize: 25.0),
                        ),
                      ),
                      onPressed: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        _formKey.currentState?.validate();
                        String num1 = textcontroller1.text;
                        String num2 = textcontroller2.text;
                        if (selectedItem1 == "Base 2") {
                          setState(() {
                            num11 = int.parse(num1, radix: 2);
                          });
                        }
                        if (selectedItem2 == "Base 2") {
                          setState(() {
                            num22 = int.parse(num2, radix: 2);
                          });
                        }
                        if (selectedItem1 == "Base 8") {
                          setState(() {
                            num11 = int.parse(num1, radix: 8);
                          });
                        }
                        if (selectedItem2 == "Base 8") {
                          setState(() {
                            num22 = int.parse(num2, radix: 8);
                          });
                        }
                        if (selectedItem1 == "Base 16") {
                          setState(() {
                            num11 = int.parse(num1, radix: 16);
                          });
                        }
                        if (selectedItem2 == "Base 16") {
                          setState(() {
                            num22 = int.parse(num2, radix: 16);
                          });
                        }
                        if (selectedItem1 == "Base 10") {
                          setState(() {
                            num11 = int.parse(num1);
                          });
                        }
                        if (selectedItem2 == "Base 10") {
                          setState(() {
                            num22 = int.parse(num2);
                          });
                        }
                        if (selectedItem == '+') {
                          setState(() {
                            answertemp2 = num11 + num22;
                            answer = answertemp2.toString();
                            binaryanswer = answertemp2.toRadixString(2);
                            octalanswer = answertemp2.toRadixString(8);
                            hexaanswer = answertemp2.toRadixString(16);
                          });
                        }
                        if (selectedItem == '-') {
                          setState(() {
                            answertemp2 = num11 - num22;
                            answer = answertemp2.toString();
                            binaryanswer = answertemp2.toRadixString(2);
                            octalanswer = answertemp2.toRadixString(8);
                            hexaanswer = answertemp2.toRadixString(16);
                            if (answertemp2 < 0) {
                              binaryanswer = 'Minus Answer';
                              octalanswer = 'Minus Answer';
                              hexaanswer = 'Minus Answer';
                            }
                          });
                        }
                        if (selectedItem == '*') {
                          setState(() {
                            answertemp2 = num11 * num22;
                            answer = answertemp2.toString();
                            binaryanswer = answertemp2.toRadixString(2);
                            octalanswer = answertemp2.toRadixString(8);
                            hexaanswer = answertemp2.toRadixString(16);
                          });
                        }
                        if (selectedItem == '/') {
                          setState(() {
                            answertemp = num11 / num22;
                            String binaryValue = decimalToBinary(answertemp);
                            String octalValue = decimalToOctal(answertemp);
                            String hexadecimalValue = decimalToHexadecimal(
                              answertemp,
                            );
                            answer = answertemp.toString();
                            binaryanswer = binaryValue;
                            octalanswer = octalValue;
                            hexaanswer = hexadecimalValue;
                          });
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: Color.fromARGB(129, 106, 185, 231),
                        width: 3.0,
                      ),
                      bottom: BorderSide(
                        color: Color.fromARGB(129, 106, 185, 231),
                        width: 3.0,
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      const SizedBox(height: 10),
                      const Padding(
                        padding: EdgeInsets.all(3.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "            Decimal",
                            style: TextStyle(fontSize: 15.0),
                            textAlign: TextAlign.left,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(1.0),
                        child: Container(
                          alignment: Alignment.center,
                          height: 40.0,
                          width: 400.0,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: Color.fromARGB(159, 28, 57, 119),
                          ),
                          child: Text(
                            answer,
                            style: const TextStyle(fontSize: 25.0),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        child: Column(
                          children: [
                            const Padding(
                              padding: EdgeInsets.all(3.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "            Binary",
                                  style: TextStyle(fontSize: 15.0),
                                  textAlign: TextAlign.left,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                alignment: Alignment.center,
                                height: 40.0,
                                width: 500.0,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                  color: Color.fromARGB(159, 28, 57, 119),
                                ),
                                child: Text(
                                  binaryanswer,
                                  style: const TextStyle(fontSize: 25.0),
                                ),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.all(3.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "            Octal",
                                  style: TextStyle(fontSize: 15.0),
                                  textAlign: TextAlign.left,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                alignment: Alignment.center,
                                height: 40.0,
                                width: 500.0,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                  color: Color.fromARGB(159, 28, 57, 119),
                                ),
                                child: Text(
                                  octalanswer,
                                  style: const TextStyle(fontSize: 25.0),
                                ),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.all(3.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "            Hexa Decimal",
                                  style: TextStyle(fontSize: 15.0),
                                  textAlign: TextAlign.left,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                alignment: Alignment.center,
                                height: 40.0,
                                width: 500.0,
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                  color: Color.fromARGB(159, 28, 57, 119),
                                ),
                                child: Text(
                                  hexaanswer,
                                  style: const TextStyle(fontSize: 25.0),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Text(
                                  'Clear',
                                  style: TextStyle(fontSize: 20.0),
                                ),
                              ),
                              onPressed: () {
                                setState(() {
                                  answer = " ";
                                  binaryanswer = " ";
                                  octalanswer = " ";
                                  hexaanswer = " ";
                                  textcontroller1.text = "";
                                  textcontroller2.text = "";
                                });
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  SizedBox selection2() {
    return SizedBox(
      width: 150,
      child: DropdownButton<String>(
        isExpanded: true,
        value: selectedItem2,
        items: items2
            .map(
              (item) => DropdownMenuItem<String>(
                value: item,
                child: Center(
                  child: Text(item, style: const TextStyle(fontSize: 24.0)),
                ),
              ),
            )
            .toList(),
        onChanged: (item) => setState(() => selectedItem2 = item),
      ),
    );
  }

  SizedBox selection1() {
    return SizedBox(
      width: 150,
      child: DropdownButton<String>(
        isExpanded: true,
        value: selectedItem1,
        items: items1
            .map(
              (item) => DropdownMenuItem<String>(
                value: item,
                child: Center(
                  child: Text(item, style: const TextStyle(fontSize: 24.0)),
                ),
              ),
            )
            .toList(),
        onChanged: (item) => setState(() => selectedItem1 = item),
      ),
    );
  }

  SizedBox Selection() {
    return SizedBox(
      width: 50,
      child: DropdownButton<String>(
        underline: const SizedBox(),
        isExpanded: true,
        value: selectedItem,
        items: items
            .map(
              (item) => DropdownMenuItem<String>(
                value: item,
                child: Center(
                  child: Text(item, style: const TextStyle(fontSize: 24.0)),
                ),
              ),
            )
            .toList(),
        onChanged: (item) => setState(() => selectedItem = item),
      ),
    );
  }
}

bool isBinaryNumber(String number) {
  for (int i = 0; i < number.length; i++) {
    if (number[i] != '0' && number[i] != '1') {
      return true;
    }
  }
  return false;
}

bool isOctalNumber(String number) {
  for (int i = 0; i < number.length; i++) {
    if (number[i].compareTo('0') < 0 || number[i].compareTo('7') > 0) {
      return true;
    }
  }
  return false;
}

bool isDecimalNumber(String value) {
  try {
    double.parse(value);
    return false;
  } catch (e) {
    return true;
  }
}

bool isHexadecimalNumber(String number) {
  final RegExp hexPattern = RegExp(r'^[0-9a-fA-F]+$');
  return !hexPattern.hasMatch(number);
}

class HelpValidator {
  bool showError = false;
  static number1(String value, String selecteditem1) {
    if (value.isEmpty) {
      return "Please enter a value";
    }
    // ignore: unrelated_type_equality_checks
    if (selecteditem1 == "Base 2" && isBinaryNumber(value)) {
      return "Enter Binary number";
    }
    if (selecteditem1 == "Base 8" && isOctalNumber(value)) {
      return "Enter Octal number";
    }
    if (selecteditem1 == "Base 16" && isHexadecimalNumber(value)) {
      return "Enter Hexa decimal number";
    }
    if (selecteditem1 == "Base 10" && isDecimalNumber(value)) {
      return "Enter Decimal number";
    }
  }
}

class HelpValidator2 {
  bool showError = false;
  static number2(String value2, String selecteditem2) {
    if (value2.isEmpty) {
      return "Please enter a value";
    }
    // ignore: unrelated_type_equality_checks
    if (selecteditem2 == "Base 2" && isBinaryNumber(value2)) {
      return "Enter Binary number";
    }
    if (selecteditem2 == "Base 8" && isOctalNumber(value2)) {
      return "Enter Octal number";
    }
    if (selecteditem2 == "Base 16" && isHexadecimalNumber(value2)) {
      return "Enter Hexa decimal number";
    }
    if (selecteditem2 == "Base 10" && isDecimalNumber(value2)) {
      return "Enter Decimal number";
    }
  }
}

String decimalToBinary(double value) {
  if (value.isNaN || value.isInfinite) {
    return value.toString(); // Handle special cases like NaN and Infinity
  }

  int intValue = value.toInt();
  String binaryIntPart = intValue.toRadixString(2);

  double fractionalPart = value - intValue;
  String binaryFractionalPart = '';

  while (fractionalPart > 0.0) {
    if (binaryFractionalPart.length >= 12) {
      // Limiting the precision to 12 digits after the decimal point
      break;
    }

    double result = fractionalPart * 2;
    int bit = result.toInt();
    binaryFractionalPart += bit.toString();
    fractionalPart = result - bit.toDouble();
  }

  return binaryFractionalPart.isEmpty
      ? binaryIntPart
      : '$binaryIntPart.$binaryFractionalPart';
}

String decimalToOctal(double value) {
  if (value.isNaN || value.isInfinite) {
    return value.toString(); // Handle special cases like NaN and Infinity
  }

  int intValue = value.toInt();
  String octalIntPart = intValue.toRadixString(8);

  double fractionalPart = value - intValue;
  String octalFractionalPart = '';

  while (fractionalPart > 0.0) {
    if (octalFractionalPart.length >= 12) {
      // Limiting the precision to 12 digits after the decimal point
      break;
    }

    double result = fractionalPart * 8;
    int digit = result.toInt();
    octalFractionalPart += digit.toString();
    fractionalPart = result - digit.toDouble();
  }

  return octalFractionalPart.isEmpty
      ? octalIntPart
      : '$octalIntPart.$octalFractionalPart';
}

String decimalToHexadecimal(double value) {
  if (value.isNaN || value.isInfinite) {
    return value.toString(); // Handle special cases like NaN and Infinity
  }

  int intValue = value.toInt();
  String hexIntPart = intValue.toRadixString(16);

  double fractionalPart = value - intValue;
  String hexFractionalPart = '';

  while (fractionalPart > 0.0) {
    if (hexFractionalPart.length >= 12) {
      // Limiting the precision to 12 digits after the decimal point
      break;
    }

    double result = fractionalPart * 16;
    int digit = result.toInt();
    hexFractionalPart += digit.toRadixString(16);
    fractionalPart = result - digit.toDouble();
  }

  return hexFractionalPart.isEmpty
      ? hexIntPart
      : '$hexIntPart.$hexFractionalPart';
}

TextInputType getTextInputType(String selectedBase) {
  if (selectedBase == 'Base 2' ||
      selectedBase == 'Base 8' ||
      selectedBase == 'Base 10') {
    return TextInputType.number;
  } else {
    return TextInputType.text;
  }
}
