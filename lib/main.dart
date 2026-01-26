import "package:flutter/material.dart";
import "presentation/widgets/calc_button.dart"; // UI de botones
import "domain/calculator_logic.dart"; // cerebro lógico

class WidgetCalculator extends StatefulWidget {
  @override
  State<WidgetCalculator> createState() => _StateCalculator();
}

class _StateCalculator extends State<WidgetCalculator> {
  // Instancia única del motor de lógica 
  final CalculatorLogic cal = CalculatorLogic();
  // ==== definir el metodo initState ====
  @override
  // === sobre-escribir el metodo initsatate definido previamente en el metodo State de la clase statefulwidget ==== 
  void initState(){
        // invocar al metodo padre: para priorizar que flutter finalice sus tareas antes que la nuestra ==== 
  	super.initState();
  	// cargar datos 
  	cal.loadData().then((_){
  	 	setState((){});
  	});
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // PANTALLA (Requisito 3: Leer directamente del Getter)
        Container(
          height: 200,
          width: double.infinity,
          color: Colors.grey[500],
          padding: const EdgeInsets.all(20),
          alignment: Alignment.bottomRight,
          child:FittedBox(
           fit: BoxFit.contain, // el texto se ajusta al tamaño automaticamente.
           alignment:Alignment.bottomRight,
           child: Text(
            cal.display, // Fuente única de verdad
            style: const TextStyle(
              color: Colors.black,
              fontSize: 50,
            ),
          ),
           
          ),
          
        ),
        // BOTONERA (Requisito 4: Conectar con setState)
        Expanded(
          child: Wrap(
            children: [
              for (var i = 0; i < 10; i++)
                CalButton(
                  label: '$i',
                  onTap: () => setState(() => cal.onPressedButton('$i')),
                  color: Colors.grey[800]!,
                ),
              CalButton(
                label: '+',
                onTap: () => setState(() => cal.onPressedButton('+')),
                color: Colors.orange!,
              ),
              CalButton(
                label: '-',
                onTap: () => setState(() => cal.onPressedButton('-')),
                color: Colors.orange!,
              ),
              CalButton(
                label: '*',
                onTap: () => setState(() => cal.onPressedButton('*')),
                color: Colors.orange!,
              ),
              CalButton(
                label: '/',
                onTap: () => setState(() => cal.onPressedButton('/')),
                color: Colors.orange!,
              ),
              CalButton(
                label: 'clear',
                onTap: () => setState(() => cal.onPressedButton('clear')),
                color: Colors.red[400]!,
              ),
              CalButton(
                label: '.',
                onTap: () => setState(() => cal.onPressedButton('.')),
                color: Colors.orange!,
              ),
              // EL BOTÓN IGUAL: Usa el método calculate y la operación guardada
              CalButton(
                label: '=',
                onTap: () => setState(() => cal.calcularResultado()),
                color: Colors.green!,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: WidgetCalculator(),
      ),
    ),
  );
}

