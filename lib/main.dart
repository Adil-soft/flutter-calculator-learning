// === import library of material for flutter UI  ====
import "package:flutter/material.dart";


class WidgetCalculator extends StatefulWidget{
 @override
 State<WidgetCalculator> createState(){
  return _StateCalculator();
 }
}
 
class _StateCalculator extends State<WidgetCalculator>{
 String display ='0';
 double number1 = 0;
 double number2 = 0;
 String operador= '';
 String operation ='';
 
 Widget _buildButton(String label, VoidCallback  onTap){
  
  return Container(
   height:100,
   width:100,
   color:Colors.blueAccent,
   margin: const EdgeInsets.all(3),
   child:ElevatedButton(
   onPressed:onTap,
   child:Text(label),
   ),
  );
  
 }
 void  _resetCalculator(){
  number1 = 0;
  number2 = 0;
  operador ='';
 }
 void _showDisplay(String message){
  setState((){
   display= message;
  });
 }
 void _calcularResultado(String op){
  number2 = double.parse(display);
  try{
	  switch(op){
	   case '+':
		    number1 += number2;
	   	    break;
	   case '-':
	   	    number1 -= number2;
	   	    break;
	   case '*':
	     	    number1 *= number2;
	   	    break;
	   case '/' when number2 !=0:
	   	    number1 /= number2;
	   	    break;
	   case '/':
	   	     _showDisplay("Division by 0");
	   	     return;
	   default:
	   	    _showDisplay("Unknown Operation");
	   	    return;
	   	    
	  }
   }catch (e){
    	_showDisplay("Unknown Error");
    	return;
   	
   }
   
  _showDisplay(number1.toString());
  _resetCalculator();
  
 }
 void _onPressedButton(String op){
  operador = op;
  if(double.tryParse(operador) != null){
   if(display == '0'){
    setState((){
     display = operador;
    });
    return;
   }else{
    setState((){
     display += operador;
    });
    return;
   }
  }
  if(operador =='clear'){
   setState((){
    display ='0';
   });
   number1 = 0;
   number2 = 0;
   operador ='';
   return;
  }
  if( operador == '.'){
   if(!display.contains('.')){
    setState((){
     display+='.';
    });
    return;
   }else return;
  }
   operation = operador;
   number1 = double.parse(display);
   setState((){
    display = '0';
   });
  }
  
 

 @override
 Widget build(BuildContext context){
  return Column(
   children:[
    Container(
     height:200,
     width:double.infinity,
     color:Colors.grey[500],
     padding:EdgeInsets.all(20),
     alignment:Alignment.bottomRight,
     child:Text('$display',
     style:TextStyle(
      color:Colors.black,
      fontSize:50,
     ),
     ),
    ),
    Container(
     child:Wrap(
      children:[
       for(var i =0 ; i < 10;i++)
        _buildButton('$i', () => _onPressedButton('$i')),
       _buildButton('+', () => _onPressedButton('+')),
       _buildButton('-', () => _onPressedButton('-')),
       _buildButton('*', () => _onPressedButton('*')),
       _buildButton('/', () => _onPressedButton('/')),
       _buildButton('clear', () => _onPressedButton('clear')),
       _buildButton('.', () => _onPressedButton('.')),
       _buildButton('=', () => _calcularResultado(operation)),
       
      ],
     ),
    ),
   ],
  );
 }
 
}



// === create core main function ==== 
void main(){

// ==== define function runapp: to run flutter app :
 runApp(
  MaterialApp(
    home:Scaffold(
      body:WidgetCalculator(),
     ),
   ),
  );


}










































