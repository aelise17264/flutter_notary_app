import 'package:flutter/material.dart';
import 'package:notary_app/scheduling_modal.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notary Scheduler App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _openSchedulingModal() {
    showGeneralDialog(
      context: context,
      pageBuilder: (context, animation, secondaryAnimation) {
        return Center(
          child: Material(color: Colors.transparent, child: SchedulingModal()),
        );
      },
    );

    // showModalBottomSheet(
    //   // isScrollControlled: true,
    //   context: context,
    //   builder: (cxt) => SchedulingModal(),
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: TextStyle(color: Color(0xffFFF5F2))),
        backgroundColor: Color(0xff064232),
        flexibleSpace: Container(
          // decoration: BoxDecoration(

          // gradient: LinearGradient(
          //   colors: [Color(0xff568F87), Color(0xfff5babb)],
          //   begin: Alignment.topCenter,
          //   end: Alignment.bottomCenter,
          // ),
          // ),
        ),
      ),
      body: DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/flower_photo1.JPG"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Container(
            margin: EdgeInsets.all(50.0),
            constraints: BoxConstraints.expand(
              height:
                  Theme.of(context).textTheme.headlineMedium!.fontSize! * 1.1 +
                  500.0,
              width:
                  Theme.of(context).textTheme.headlineMedium!.fontSize! * 1.1 +
                  500.0,
            ),
            decoration: BoxDecoration(
              color: Color(0xffFFF5F2).withValues(alpha: 0.87),
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            // color: Color(0xffFFF5F2).withValues(alpha: 0.87),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text('You have pushed the button this many times:'),
                Text(
                  '$_counter',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _openSchedulingModal();
        },
        tooltip: 'Schedule',
        icon: const Icon(Icons.calendar_month),
        label: Text("Schedule Your Notary Appoinment"),
        backgroundColor: Color(0xffFFF5F2),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
