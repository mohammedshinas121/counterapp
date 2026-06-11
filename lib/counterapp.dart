import 'package:counterapp/countercontroller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "COUNTER APP",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
      ),
      backgroundColor: const Color.fromARGB(255, 14, 43, 14),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/aa.jpg"),
                fit: BoxFit.fill,
              ),
            ),
          ),

          Positioned(
            left: 12,

            child: Container(
              height: 300,
              width: 300,

              decoration: BoxDecoration(
                border: BoxBorder.all(
                  color: const Color.fromARGB(255, 248, 244, 244),
                ),
                color: const Color.fromARGB(255, 114, 114, 21),
              ),
            ),
          ),
          Positioned(
            bottom: 350,
            left: 19,
            child: TextButton(
              onPressed: () {
                context.read<Countercontroller>().increment();
              },
              child: Text(
                "+",
                style: TextStyle(fontSize: 70, color: Colors.black),
              ),
            ),
          ),
          Positioned(
            bottom: 350,
            right: 220,
            child: TextButton(
              onPressed: () {
                context.read<Countercontroller>().dicrement();
              },
              child: Text(
                "-",
                style: TextStyle(fontSize: 70, color: Colors.black),
              ),
            ),
          ),
          Positioned(
            bottom: 450,
            left: 150,
            child: Text(
              context.watch<Countercontroller>().counting.count.toString(),
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
          ),
          Positioned(
            right: 300,
            child: Text(
              "سُبْحَانَ اللهِ",
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
