import 'package:flutter/material.dart';
import 'functionality.dart';

class CalculatorUI extends StatefulWidget {
  final CalculatorLogic calculator;
  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const CalculatorUI({
    super.key,
    required this.calculator,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<CalculatorUI> createState() => _CalculatorUIState();
}

class _CalculatorUIState extends State<CalculatorUI> {
  void _handleButton(String value) {
    setState(() {
      widget.calculator.onButtonClick(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.isDarkMode ? Colors.black : Colors.white;
    final secondaryColor = widget.isDarkMode ? Colors.white70 : Colors.black87;
    final operatorColor = const Color(0xFFFF9F0A); // Orange accent color

    return Container(
      color: backgroundColor,
      child: Column(
        children: [
          // Theme Toggle
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: Icon(
                    widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                    color: secondaryColor,
                  ),
                  onPressed: () => widget.onThemeChanged(!widget.isDarkMode),
                ),
              ],
            ),
          ),
          // Display Area
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (widget.calculator.input.isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(
                      right: 20,
                      left: 20,
                      top: 10,
                    ),
                    alignment: Alignment.centerRight,
                    child: Text(
                      widget.calculator.input,
                      textAlign: TextAlign.right,
                      style: TextStyle(fontSize: 24, color: secondaryColor),
                    ),
                  ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(
                    right: 20,
                    left: 20,
                    bottom: 10,
                  ),
                  alignment: Alignment.centerRight,
                  child: Text(
                    widget.calculator.output.isEmpty
                        ? '0'
                        : widget.calculator.output,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w300,
                      color: widget.isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Calculator Buttons
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildButton(
                      'C',
                      color: widget.isDarkMode
                          ? Colors.grey[900]
                          : Colors.grey[200],
                      textColor: operatorColor,
                    ),
                    buildButton(
                      '%',
                      color: widget.isDarkMode
                          ? Colors.grey[900]
                          : Colors.grey[200],
                      textColor: operatorColor,
                    ),
                    buildButton(
                      '+/-',
                      color: widget.isDarkMode
                          ? Colors.grey[900]
                          : Colors.grey[200],
                      textColor: operatorColor,
                    ),
                    buildButton(
                      '⌫',
                      color: widget.isDarkMode
                          ? Colors.grey[900]
                          : Colors.grey[200],
                      textColor: operatorColor,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildButton('7'),
                    buildButton('8'),
                    buildButton('9'),
                    buildButton('÷', color: operatorColor),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildButton('4'),
                    buildButton('5'),
                    buildButton('6'),
                    buildButton('×', color: operatorColor),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildButton('1'),
                    buildButton('2'),
                    buildButton('3'),
                    buildButton('-', color: operatorColor),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    buildButton('0'),
                    buildButton('.'),
                    buildButton('=', color: operatorColor),
                    buildButton('+', color: operatorColor),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButton(
    String text, {
    Color? color,
    Color? textColor,
    int flex = 1,
  }) {
    final defaultButtonColor = widget.isDarkMode
        ? Colors.grey[850]
        : Colors.grey[300];
    final defaultTextColor = widget.isDarkMode ? Colors.white : Colors.black;

    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: () => _handleButton(text == 'C' ? 'AC' : text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? defaultButtonColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20),
            elevation: 0,
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 24,
              color:
                  textColor ??
                  (color == null ? defaultTextColor : Colors.white),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
