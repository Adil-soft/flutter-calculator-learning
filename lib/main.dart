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
       Container(
        height:100,
        width:100,
        margin:EdgeInsets.all(3),
        color:Colors.blueAccent,
        child:ElevatedButton(
         onPressed:(){
          setState((){
            if(display =='0'){
             display = '$i';
            }else{
             display += '$i';
            }
          }
          );
          print("button:$i pulsado");
         },
         child:Text("$i"),
        ),
       ),
        Container(
        height:100,
        width:100,
        margin:EdgeInsets.all(3),
        color:Colors.blueAccent,
        child:ElevatedButton(
         onPressed:(){
          number1 = double.parse(display);
          operador = '+';
          setState((){
           display ='0';
          });
         },
         child:Text("+"),
        ),
       ),
       Container(
        height:100,
        width:100,
        margin:EdgeInsets.all(3),
        color:Colors.blueAccent,
        child:ElevatedButton(
         onPressed:(){
           operador ='-';
           number1 = double.parse(display);
           setState((){
            display = '0';
            
           });
         },
         child:Text('-'),
         
        ),
       ),
       Container(
        height:100,
        width:100,
        margin:EdgeInsets.all(3),
        color:Colors.blueAccent,
        child:ElevatedButton(
         onPressed:(){
          number1 = double.parse(display);
          operador='*';
          setState((){
           display = '0';
          });
         },
         child:Text('*'),
        ),
       ),
       Container(
        height:100,
        width:100,
        margin:EdgeInsets.all(3),
        color:Colors.blueAccent,
        child:ElevatedButton(
         onPressed:(){
          number1 = double.parse(display);
          operador = '/';
          setState((){
           display = '0';
          });
         },
         child:Text('/'),
        ),
       ),
       Container(
        height:100,
        width:100,
        margin:EdgeInsets.all(3),
        color:Colors.blueAccent,
        child:ElevatedButton(
         onPressed:(){
           setState((){
            display = '0';
            number1 = 0;
           });
         },
         child:Text("Clear"),
        ),
       ),
       Container(
        height:100,
        width:100,
        margin:EdgeInsets.all(3),
        color:Colors.blueAccent,
        child:ElevatedButton(
         onPressed:(){
          setState((){
           display+= '.';
          });
         },
         child:Text('.'),
        ),
       ),
       Container(
        height:100,
        width:100,
        margin:EdgeInsets.all(3),
        color:Colors.blueAccent,
        child:ElevatedButton(
         onPressed:(){
           number2 = double.parse(display);
           if( operador == '+'){
              number1 += number2;
           }
           if( operador == '-'){
             number1 -= number2;
           }
           if( operador == '*'){
             number1 *= number2;
           }
           if( operador == '/'  && number2 != 0){
            number1 /= number2;
           }else if( number2 == 0){
            setState((){
             display ="Error";
             return;
            });
           }
           setState((){
            display = number1.toString();
            number1 = 0;
            number2 = 0;
            operador ='';
            
           });
         },
         child:Text("="),
        ),
       ),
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










































