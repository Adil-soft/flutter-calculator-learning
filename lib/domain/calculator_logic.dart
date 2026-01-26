import "package:shared_preferences/shared_preferences.dart";

class CalculatorLogic{
 String _display ='0';
 double _number1 = 0;
 double _number2 = 0;
 String _operador = '';
 String _operation ='';
 //Getter: nos permite al main obtener el display sin cambiarlo. "modo lectura"
 String get display => _display;
 String get operation => _operation;
 
 //==== shared preferences: save data==== 
 Future<void> _saveData() async{
 // iniciar una instancia prefs con el semaforo await que nos permite esperar a que se guarde el dato sin interumpir la app ====
  final prefs = await SharedPreferences.getInstance();
  //=== guardar el dato display en el disco duro ====
  await prefs.setString("key_display", _display);
 }
 // ==== shared preferences: load data ====
 Future<void> loadData() async{
  final prefs = await SharedPreferences.getInstance();
  _display = prefs.getString("key_display") ?? '0';
  
 }
 // ==== PROCESS INPUT BUTTON ==== 
 void onPressedButton(String op){
  _operador = op;
  if(double.tryParse(_operador) != null){
   if(_display == '0'){
    _display = _operador;
    _saveData();
    return;
   }else{
    _display += _operador;
    _saveData();
    return;
   }
  }
  if(_operador =='clear'){
    _display = '0';
   _number1 = 0;
   _number2 = 0;
   _operador ='';
   _saveData();
   return;
  }
  if( _operador == '.'){
   if(!_display.contains('.')){
    _display +='.';
    _saveData();
    return;
   }else return;
  }
   _operation = _operador;
   _number1 = double.parse(_display);
   _saveData();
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
	   	     _saveData();
	   	     return;
	   default:
	    	    _saveData();
	   	    _display = "Unknown operation";
	   	    return;
	   	    
	  }
   }catch (e){
    	_display = "Unknown Error";
    	_saveData();
    	return;
   	
   }
   
  _display = _number1.toStringAsFixed(2).replaceAll(RegExp(r'\.00$'),'');
  _saveData();
  _resetCalculator();
  
 }
 
 // ==== RESET ====
  void  _resetCalculator(){
  _number1 = 0;
  _number2 = 0;
  _operador ='';
 }
 
 
 

}
