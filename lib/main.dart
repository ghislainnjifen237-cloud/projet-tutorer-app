import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

void main(){
  runApp(MaterialApp(
    theme: ThemeData(
    colorSchemeSeed: Colors.red,
    scaffoldBackgroundColor: Colors.white,
    ),
    debugShowCheckedModeBanner: false,
    home: Homepage(),
  ));
}

class Homepage extends StatefulWidget{
  const Homepage({super.key});

  @override
  State<Homepage> createState() {
    return HomepageStates();
  }
}

class HomepageStates extends State<Homepage> {

  int counter = 0;

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Were Are You'),
        elevation: 15,
      ),

      // body: ListView(
      //   children: [
      //     Text("this is a list of button types on flutter"),
      //     ElevatedButton(
      //       onPressed: (){}, 
      //       child: Text('elevated button')),
      //     OutlinedButton(
      //         onPressed: (){}, 
      //         child: Text('outlined button')),
      //     TextButton(
      //           onPressed: (){}, 
      //           child: Text('text button')),
      //     IconButton(
      //           onPressed: (){}, 
      //           icon: Icon(Icons.bed))
      //   ],
      // ),
       body: Center(
           child: SpinKitRipple(
             color: Colors.blue,
             size: 150.0,
           ),
       ),
       bottomNavigationBar: NavigationBar(destinations: [
        NavigationDestination(icon: Icon(Icons.group), label: 'groups'),
        NavigationDestination(icon: Icon(Icons.message), label: 'Messages'),
  ]),

      floatingActionButton: FloatingActionButton(
        onPressed: (){
          setState(() {
            counter += 1;
          });
        },
        child: Icon(Icons.add),),
    );
  }
}

class NavigationDestition {
}