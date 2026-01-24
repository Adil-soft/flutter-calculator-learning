class CalculatorLogic{
 String _display ='0';
 double _number1 = 0;
 double _number2 = 0;
 String _operador = '';
 String _operation ='';
 //Getter: nos permite al main obtener el display sin cambiarlo. "modo lectura"
 String get display => _display;
 String get operation => _operation;
 // ==== PROCESS INPUT BUTTON ==== 
 void onPressedButton(String op){
  _operador = op;
  if(double.tryParse(_operador) != null){
   if(_display == '0'){
    _display = _operador;
    return;
   }else{
    _display += _operador;
    return;
   }
  }
  if(_operador =='clear'){
    _display = '0';
   _number1 = 0;
   _number2 = 0;
   _operador ='';
   return;
  }
  if( _operador == '.'){
   if(!_display.contains('.')){
    _display +='.';
    return;
   }else return;
  }
   _operation = _operador;
   _number1 = double.parse(_display);
   _display ='0';
 }
 
  // ==== PROCESAR LA OPERACION =====
  void calcularResultado(){
   if(_operation.isEmpty) return;
   
  _number2 = double.parse(_display);
  try{
	  switch(_operation){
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
	   	     _display = "Division by 0";
	   	     return;
	   default:
	   	    _display = "Unknown operation";
	   	    return;
	   	    
	  }
   }catch (e){
    	_display = "Unknown Error";
    	return;
   	
   }
   
  _display = _number1.toStringAsFixed(2).replaceAll(RegExp(r'\.00$'),'');
  _resetCalculator();
  
 }
 
 // ==== RESET ====
  void  _resetCalculator(){
  _number1 = 0;
  _number2 = 0;
  _operador ='';
 }
 
 
 

}
