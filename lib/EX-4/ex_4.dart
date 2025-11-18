import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

const int min = 0;
final double avgIndouble = max / 2;
final int avg = avgIndouble.toInt();
const int max = 10;

class Ex4 extends StatefulWidget {
  final String subject;
  const Ex4({super.key,required this.subject});


  @override
  State<Ex4> createState() => _Ex4State();
}

class _Ex4State extends State<Ex4> {
  int currentValue = avg;
  int reminespace = avg;

  Color? get color {
    if (currentValue <= avg) {
      if (currentValue == avg) {
        return Colors.green;
      }

      return const Color.fromARGB(255, 159, 246, 162);
    } else {
      return const Color.fromARGB(255, 11, 66, 13);
    }
  }

  void add() {
    setState(() {
      if (currentValue < max) {
        currentValue += 1;
        reminespace = max - currentValue;
      }
    });
  }

  void minus() {
    setState(() {
      if (currentValue > min) {
        currentValue -= 1;
        reminespace = max - currentValue;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      margin: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(103, 86, 86, 86),
            offset: Offset(0, 3),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        children: [
          Text('My score in ${widget.subject}', style: TextStyle(fontSize: 20)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                onPressed: minus,
                icon: FaIcon(FontAwesomeIcons.minus),
              ),
              IconButton(onPressed: add, icon: FaIcon(FontAwesomeIcons.plus)),
            ],
          ),
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
            child: Stack(
              children: [
                Container(
                  height: 30,
                  child: Row(
                    children: [
                      Expanded(
                        flex: currentValue,
                        child: Container(
                          decoration: BoxDecoration(color: color),
                        ),
                      ),
                      Expanded(flex: reminespace, child: Container()),
                    ],
                  ),
                ),
                Container(
                  height: 30,
                  width: 1000,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(
                      width: 0.3,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
