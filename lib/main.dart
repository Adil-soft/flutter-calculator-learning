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
        height:200,
        width:200,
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
        height:200,
        width:200,
        margin:EdgeInsets.all(3),
        color:Colors.blueAccent,
        child:Text("+"),
       ),
       Container(
        height:200,
        width:200,
        margin:EdgeInsets.all(3),
        color:Colors.blueAccent,
        child:Text("C"),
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










































