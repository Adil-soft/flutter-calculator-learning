import "package:flutter/material.dart";
import "package:appcal/presentation/screens/calc_screen.dart";


void main() {
  runApp(const CalculatorApp(),);
}


class CalculatorApp extends StatelessWidget{
	const CalculatorApp({super.key});
 	
 	@override
 	Widget build(BuildContext context){
 		
 	 	return MaterialApp(
 	 	        debugShowCheckedModeBanner: false, 
 	 	        theme:ThemeData(
 	 	         brightness:Brightness.dark,
 	 	         useMaterial3:true,
 	 	        ),
      			home: Scaffold(
        		 body: WidgetCalculator(),
      		),
    	     );
 	}

}
