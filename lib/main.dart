import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:getx_class_ostad/counter_controller.dart';

void main(){
  runApp(CounterApp());
}

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: HomeScreen(),
      //ekhane initail kore dite hobe
      initialBinding: ControllerBindings(),
    );
  }
}

//Controller ke bindings korte
class ControllerBindings extends Bindings {
  @override
  void dependencies() {
   Get.put(CounterController());
  }

}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter App'),
      ),

      body: Center(
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GetBuilder<CounterController>(
          builder: (counterController){
            return Text("Counter Value : ${counterController.count}",
              style: TextStyle(fontSize: 24),
            );
          }
        )
      ],
    ),
    ),
    floatingActionButton: FloatingActionButton(
    onPressed: Get.find<CounterController>().incrementCount,
    child: Icon(Icons.add),
    ),

    );
  }
}



