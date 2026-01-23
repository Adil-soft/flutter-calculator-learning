import "package:flutter/material.dart";



class CalButton extends StatelessWidget{
 final String label;
 final VoidCallback onTap;
 final Color color;
 //CONSTRUCTOR NOMBRADO OBLIGATORIO:
 const CalButton({
  required this.label,
  required this.onTap,
  required this.color,
 });
 
 @override
 Widget build(BuildContext context){
  
  return Container(
   height:100,
   width:100,
   margin: const EdgeInsets.all(3),
   child:ElevatedButton(
   style:ElevatedButton.styleFrom(
    backgroundColor:color,
    foregroundColor:Colors.white,
    shape: const RoundedRectangleBorder(), //  (Para que sean botones cuadrados o con bordes rectos). 
   ),
   onPressed:onTap,
   child:Text(label),
   ),
  );
  
  
 }


}
