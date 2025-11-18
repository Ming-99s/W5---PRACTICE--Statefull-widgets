import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Ex2 extends StatefulWidget {
  const Ex2({super.key});

  @override
  State<Ex2> createState() => _Ex2State();
}

class _Ex2State extends State<Ex2> {
  bool isFavorite = false;
  IconData get icon => isFavorite ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.heart;
  Color get heartcolor => isFavorite ? Colors.red : const Color.fromARGB(68, 0, 0, 0);
  

  void fillColor(){
    setState(() {
    if(isFavorite){
      isFavorite = false;
    }
    else{
      isFavorite =true;
    }
      
    });

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.all(10),
      decoration :BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 0.5,color: const Color.fromARGB(93, 107, 107, 107))
        )
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Text('title' ,style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                 Text('description', style: TextStyle(color: const Color.fromARGB(255, 88, 87, 87)),)
              ],
            )
          ),
          IconButton(
            onPressed: fillColor, 
            icon: FaIcon(icon ,color: heartcolor)
          )
        ],
      ),

    );
  }
}