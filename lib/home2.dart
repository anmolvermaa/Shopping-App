import 'package:demo_app/ProviderClass.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Providerr2 extends StatefulWidget {

  List<int> number;
  Providerr2({super.key, required this.number});

  @override
  State<Providerr2> createState() => _Providerr2State();

}

class _Providerr2State extends State<Providerr2> {

  
  @override
  Widget build(BuildContext context) {
    
    return Consumer<Pro>(
      builder:
          (context, value, child) => Scaffold(
            appBar: AppBar(title: Text("Provider"), centerTitle: true),

            floatingActionButton: FloatingActionButton(
              child: Icon(Icons.add),
              onPressed: () {
                value.add();
                print("Incrementing the number ");
              },
            ),

            body: Column(
              children: [
                Center(
                  child: Text(
                    widget.number.last.toString(),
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
                    itemCount: widget.number.length,
                    itemBuilder: (context, index) {
                      return Text(
                        widget.number[index].toString(),
                        style: TextStyle(fontSize: 18),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
