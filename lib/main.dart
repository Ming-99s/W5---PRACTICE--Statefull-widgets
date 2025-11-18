import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'EX-1/ex_1.dart';
import 'EX-2/ex_2_step_1_start.dart';
import 'EX-3/ex_3_start.dart';
import 'EX-4/ex_4.dart';

void main() => runApp(DevicePreview(builder: (context) => runExample()));

// =====For Ex1======

// class runExample extends StatelessWidget {
//   const runExample({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//      debugShowCheckedModeBanner: false,
//       home:Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Ex1(),SizedBox(height: 5,),
//           Ex1(),SizedBox(height: 5,),
//           Ex1(),
//         ],
//       ),

//       )

//     );
//   }
// }

// =====For Ex2======

// class runExample extends StatelessWidget {
//   const runExample({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,

//       home: Scaffold(
//         appBar: AppBar(title: Text('Favorite cards',style: TextStyle(color: Colors.white),),backgroundColor: Colors.blue,),
//         body: SafeArea(
//           child: Column(
//             children: [
//               Ex2(),
//               SizedBox(height: 5),
//               Ex2(),
//               SizedBox(height: 5),
//               Ex2(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// ========For Ex3========

// class runExample extends StatelessWidget {
//   const runExample({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Ex3();
//   }
// }

// ========For Ex4==========

class runExample extends StatelessWidget {
  const runExample({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.green,
        
        body: Container(
          
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Ex4(subject: 'Flutter'),
              Ex4(subject: 'Dart',),
              Ex4(subject: 'React',),


              ],
            
          ),
        ),
      ),
    );
  }
}
