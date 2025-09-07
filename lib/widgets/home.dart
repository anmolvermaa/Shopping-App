import 'package:flutter/material.dart';
import 'package:number_paginator/number_paginator.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int totalPages = 10;
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Pagination",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              child: Center(
                // child: Text(
                //   "Page number = ${currentPage + 1}",
                //   style: TextStyle(
                //     color: Colors.white,
                //     fontWeight: FontWeight.bold,
                //     fontSize: 20,
                //   ),
                // ),
                child: Cla(number: currentPage),
              ),
            ),
          ),
          // Number paginator for the pagination.
          NumberPaginator(
            numberPages: totalPages,
            onPageChange: (index) {
              setState(() {
                currentPage = index;
              });
            },
          ),
        ],
      ),
    );
  }
}

class Cla extends StatelessWidget {
  final int number;
  const Cla({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.amber,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Text("Page number ${number + 1}")],
      ),
    );
  }
}
