import "package:flutter/material.dart";
import "package:flutter/services.dart"; 
import "package:appcal/presentation/widgets/calc_button.dart"; 
import "package:appcal/domain/calculator_logic.dart"; 

class WidgetCalculator extends StatefulWidget {
  @override
  State<WidgetCalculator> createState() => _StateCalculator();
}

class _StateCalculator extends State<WidgetCalculator> {
  final CalculatorLogic cal = CalculatorLogic();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    cal.loadData().then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _handleInput(String input) {
    setState(() {
      if (input == '=') {
        cal.calcularResultado();
      } else {
        cal.onPressedButton(input);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Colores industriales 2026
    const Color exteriorBackground = Color(0xFF0A0A0A); 
    const Color consoleBackground = Color(0xFF161616);  

    return Scaffold(
      backgroundColor: exteriorBackground,
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 450, maxHeight: 850),
          decoration: BoxDecoration(
            color: consoleBackground,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.8),
                blurRadius: 60,
                spreadRadius: 10,
              )
            ],
            border: Border.all(color: Colors.white10, width: 1),
          ),
          child: Column(
            children: [
              _buildSystemBar(),
              _buildDisplay(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: _buildButtonGrid(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSystemBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("POS-TERMINAL v1.0", 
            style: TextStyle(color: Colors.greenAccent, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
          Text(DateTime.now().toString().substring(0, 16), 
            style: const TextStyle(color: Colors.white24, fontSize: 10, fontFamily: 'monospace')),
        ],
      ),
    );
  }

  Widget _buildDisplay() {
    return Container(
      height: 180,
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      alignment: Alignment.bottomRight,
      decoration: const BoxDecoration(
        color: Colors.black,
        border: Border(bottom: BorderSide(color: Colors.greenAccent, width: 0.5)),
      ),
      child: FittedBox(
        fit: BoxFit.contain,
        child: Text(
          cal.display,
          style: const TextStyle(
            color: Colors.white, 
            fontSize: 100, 
            fontWeight: FontWeight.w200,
            fontFamily: 'monospace', 
          ),
        ),
      ),
    );
  }

  Widget _buildButtonGrid() {
    final List<Map<String, dynamic>> buttons = [
      {'label': 'C', 'val': 'clear', 'color': Colors.redAccent},
      {'label': '/', 'val': '/', 'color': Colors.orange},
      {'label': '*', 'val': '*', 'color': Colors.orange},
      {'label': '-', 'val': '-', 'color': Colors.orange},
      {'label': '7', 'val': '7', 'color': Colors.grey[900]},
      {'label': '8', 'val': '8', 'color': Colors.grey[900]},
      {'label': '9', 'val': '9', 'color': Colors.grey[900]},
      {'label': '+', 'val': '+', 'color': Colors.orange},
      {'label': '4', 'val': '4', 'color': Colors.grey[900]},
      {'label': '5', 'val': '5', 'color': Colors.grey[900]},
      {'label': '6', 'val': '6', 'color': Colors.grey[900]},
      {'label': '=', 'val': '=', 'color': Colors.green[700]},
      {'label': '1', 'val': '1', 'color': Colors.grey[900]},
      {'label': '2', 'val': '2', 'color': Colors.grey[900]},
      {'label': '3', 'val': '3', 'color': Colors.grey[900]},
      {'label': '0', 'val': '0', 'color': Colors.grey[900]},
      {'label': '.', 'val': '.', 'color': Colors.grey[900]},
    ];

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.2, 
      ),
      itemCount: buttons.length,
      itemBuilder: (context, index) {
        final btn = buttons[index];
        return CalButton(
          label: btn['label'],
          onTap: () => _handleInput(btn['val']),
          color: btn['color'] ?? Colors.grey[900]!,
        );
      },
    );
  }
}

