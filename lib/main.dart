// === import library of material for flutter UI  ====
import "package:flutter/material.dart";
import "calc_button.dart";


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
        CalButton(label:'$i',onTap: () => _onPressedButton('$i'), color:Colors.grey[800]!),
       CalButton(label:'+', onTap:() => _onPressedButton('+'), color:Colors.orange!),
       CalButton(label:'-', onTap:() => _onPressedButton('-'), color:Colors.orange!),
       CalButton(label:'*', onTap:() => _onPressedButton('*'), color:Colors.orange!),
       CalButton(label:'/', onTap:() => _onPressedButton('/'), color:Colors.orange!),
       CalButton(label:'clear', onTap:() => _onPressedButton('clear'), color:Colors.red[400]!),
       CalButton(label:'.', onTap:() => _onPressedButton('.'), color:Colors.orange!),
       CalButton(label:'=', onTap:() => _calcularResultado(_operation), color:Colors.green!),
       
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










































