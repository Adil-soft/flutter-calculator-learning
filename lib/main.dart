// === import library of material for flutter UI  ====
import "package:flutter/material.dart";


class WidgetCalculator extends StatefulWidget{
 @override
 State<WidgetCalculator> createState(){
  return _StateCalculator();
 }
}
 
class _StateCalculator extends State<WidgetCalculator>{
 String _display ='0';
 double _number1 = 0;
 double _number2 = 0;
 String _operador= '';
 String _operation ='';
 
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
  _number1 = 0;
  _number2 = 0;
  _operador ='';
 }
 void _showDisplay(String message){
  setState((){
   _display= message;
  });
 }
 void _calcularResultado(String op){
  _number2 = double.parse(_display);
  try{
	  switch(op){
	   case '+':
		    _number1 += _number2;
	   	    break;
	   case '-':
	   	    _number1 -= _number2;
	   	    break;
	   case '*':
	     	    _number1 *= _number2;
	   	    break;
	   case '/' when _number2 !=0:
	   	    _number1 /= _number2;
	   	    break;
	   case '/':
	   	     _showDisplay("Division by 0");
	   	     return;
	   default:
	   	    _showDisplay("Unknown operation");
	   	    return;
	   	    
	  }
   }catch (e){
    	_showDisplay("Unknown Error");
    	return;
   	
   }
   
  _showDisplay(_number1.toString());
  _resetCalculator();
  
 }
 void _onPressedButton(String op){
  _operador = op;
  if(double.tryParse(_operador) != null){
   if(_display == '0'){
    setState((){
     _display = _operador;
    });
    return;
   }else{
    setState((){
     _display += _operador;
    });
    return;
   }
  }
  if(_operador =='clear'){
   setState((){
    _display ='0';
   });
   _number1 = 0;
   _number2 = 0;
   _operador ='';
   return;
  }
  if( _operador == '.'){
   if(!_display.contains('.')){
    setState((){
     _display+='.';
    });
    return;
   }else return;
  }
   _operation = _operador;
   _number1 = double.parse(_display);
   setState((){
    _display = '0';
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
     child:Text('$_display',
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
       _buildButton('=', () => _calcularResultado(_operation)),
       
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










































