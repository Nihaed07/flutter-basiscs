import 'package:flutter/material.dart';

// To keep the design sleek, we will define a custom color for the buttons
const Color buttonColor = Color.fromARGB(255, 68, 68, 68);
const Color accentColor = Color.fromARGB(255, 255, 149, 0);
const Color clearColor = Color.fromARGB(255, 219, 78, 70);

class GeminiCalculator extends StatefulWidget {
  const GeminiCalculator({super.key});

  @override
  State<GeminiCalculator> createState() => _GeminiCalculatorState();
}

class _GeminiCalculatorState extends State<GeminiCalculator> {
  // State variables to hold the calculation data
  String value = '0'; // First operand
  String secondValue = ''; // Second operand 
  String operator = ''; // Current operator (+, -, *, /)
  String displayedValue = '0'; // What the user currently sees
  bool isResultCalculated = false;

  @override
  void initState() {
    super.initState();
    displayedValue = value;
  }

  // --- LOGIC FUNCTIONS ---

  void clearAll() {
    setState(() {
      value = '0';
      secondValue = '';
      operator = '';
      displayedValue = '0';
      isResultCalculated = false;
    });
  }

  void onDigitPress(String digit) {
    if (isResultCalculated) {
      // Start a new calculation if a result was just shown
      clearAll();
      value = digit;
    } else if (operator.isEmpty) {
      // Entering first operand (value)
      if (value == '0') {
        value = digit; // Replace initial '0'
      } else {
        value += digit;
      }
    } else {
      // Entering second operand (secondValue)
      secondValue += digit;
      print(secondValue);
    }

    // Update the displayed value
    setState(() {
      if (operator.isEmpty) {
        displayedValue = value;
      } else {
        displayedValue = '$value$operator$secondValue';
      }
    });
  }

   void _performCalculation() {
    // 1. Convert strings to numbers
    double num1 = double.parse(value) ?? 0.0;
    double num2 = double.parse(secondValue) ?? 0.0;
    double result = 0.0;

    // 2. Perform calculation based on the operator
    switch (operator) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case 'x':
        result = num1 * num2;
        break;
        case '<=' :
        displayedValue.length -1;
      case '÷':
        if (num2 != 0) {
          result = num1 / num2;
        } else {
          // Handle division by zero
          value = "Error"; 
          return;
        }
        break;
      default:
        return;
    }
    
    // 3. Update the primary operand with the result (allowing chaining)
    // Use .toStringAsFixed(8) to limit decimals and remove trailing zeros
    value = result.toStringAsFixed(8).replaceAll(RegExp(r'\.?0+$'), '');
  }

  void onOperatorPress(String op) {
    if (value.isEmpty || value == '0') return; // Cannot start with an operator

    if (secondValue.isNotEmpty && operator.isNotEmpty) {
      // If user enters an operator after the second value,
      // calculate the running total before setting the new operator.
      _performCalculation();
    }

    setState(() {
      operator = op;
      isResultCalculated = false;
      displayedValue = '$value$operator';
    });
  }

  void onEqualsPress() {
    if (value.isEmpty || secondValue.isEmpty || operator.isEmpty) return;
    
    _performCalculation();
    
    setState(() {
      // The result is already in the 'value' variable after calculation
      displayedValue = value; 
      // Reset variables for the next chain operation (if needed)
      secondValue = ''; 
      operator = '';
      isResultCalculated = true;
    });
  }

 

  // Helper widget to build calculator buttons
  Widget buildButton(String text, Color bgColor, VoidCallback onPressed, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(40),
          child: Container(
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: bgColor,
              boxShadow: [
                BoxShadow(
                  color: bgColor.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Center(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 35,
                  color: Colors.white,
                  fontWeight: (text == 'AC' || text == '÷' || text == 'x' || text == '-' || text == '+' || text == '=') ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void onBackspacePress() {
    setState(() {
      if (isResultCalculated) {
        // Clear everything if backspace is pressed right after calculating a result
        clearAll();
      } else if (secondValue.isNotEmpty) {
        // Delete from second value
        secondValue = secondValue.substring(0, secondValue.length - 1);
        displayedValue = '$value $operator $secondValue';
        if (secondValue.isEmpty) {
          displayedValue = '$value $operator';
        }
      } else if (operator.isNotEmpty) {
        // Remove the operator if the second value is empty
        operator = '';
        displayedValue = value;
      } else if (value.length > 1) {
        // Delete from first value
        value = value.substring(0, value.length - 1);
        displayedValue = value;
      } else {
        // Last digit remaining, reset to '0'
        value = '0';
        displayedValue = '0';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey.shade900,
        elevation: 0,
        title: const Center(
          child: Text(
            'FLUTTER CALCULATOR',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 20,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Display Area
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                reverse: true,
                scrollDirection: Axis.horizontal,
                child: Text(
                  // Display the current state (either full equation or final result)
                  displayedValue,
                  style: const TextStyle(
                    color: Colors.white, 
                    fontSize: 80,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ),
          ),
          
          // Separator line
          Container(
            height: 1,
            color: Colors.white10,
            margin: const EdgeInsets.symmetric(horizontal: 10),
          ),

          // Calculator Button Grid
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              children: [
                // Row 1: AC, ÷, %, Backspace
                Row(
                  children: [
                    // AC button
                    buildButton('AC', clearColor, clearAll),
                    // Division button
                    buildButton('÷', accentColor, () => onOperatorPress('÷')),
                    // Multiplication button
                    buildButton('x', accentColor, () => onOperatorPress('x')),
                    // Subtraction button
                    buildButton('-', accentColor, () => onOperatorPress('-')),
                  ],
                ),
                // Row 2: 7, 8, 9, x
                Row(
                  children: [
                    buildButton('7', buttonColor, () => onDigitPress('7')),
                    buildButton('8', buttonColor, () => onDigitPress('8')),
                    buildButton('9', buttonColor, () => onDigitPress('9')),
                    buildButton('+', accentColor, () => onOperatorPress('+')), // Addition
                  ],
                ),
                // Row 3: 4, 5, 6, -
                Row(
                  children: [
                    buildButton('4', buttonColor, () => onDigitPress('4')),
                    buildButton('5', buttonColor, () => onDigitPress('5')),
                    buildButton('6', buttonColor, () => onDigitPress('6')),
                    // Equals button
                    buildButton('=', accentColor, onEqualsPress), 
                  ],
                ),
                // Row 4: 1, 2, 3, +
                Row(
                  children: [
                    buildButton('1', buttonColor, () => onDigitPress('1')),
                    buildButton('2', buttonColor, () => onDigitPress('2')),
                    buildButton('3', buttonColor, () => onDigitPress('3')),
                    buildButton('<', clearColor, onBackspacePress),
                    // The original code had an extra button here; using the space for 0 and .
                  ],
                ),
                // Row 5: 0, ., =
                Row(
                  children: [
                    // Zero button (takes double width)
                    buildButton('0', buttonColor, () => onDigitPress('0'), flex: 2),
                    // Decimal button
                    buildButton('.', buttonColor, () => onDigitPress('.')),
                    // Placeholder to balance the row (to match the 4-column layout)
                    const Expanded(child: SizedBox(width: 1)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
