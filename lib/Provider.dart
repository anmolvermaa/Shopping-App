import 'package:demo_app/ProviderClass.dart';
import 'package:demo_app/home2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Providerr extends StatefulWidget {
  
  const Providerr({super.key});

  @override
  State<Providerr> createState() => _ProviderState();

}

class _ProviderState extends State<Providerr> {

  @override
  Widget build(BuildContext context) {

    List<int> number = Provider.of<Pro>(context, listen: true).get();

    return Scaffold(
      appBar: AppBar(title: Text("Provider"), centerTitle: true),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          setState(() {
            number.add(number.last + 1);
          });
          print("Incrementing the number ");
        },
      ),

      body: Column(
        children: [
          Center(
            child: Text(
              number.last.toString(),
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: number.length,
              itemBuilder: (context, index) {
                return Text(
                  number[index].toString(),
                  style: TextStyle(fontSize: 18),
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Providerr2(number: number),
                ),
              );
            },
            child: Text("Next"),
          ),
        ],
      ),
    );
  }
}
