import 'package:flutter/material.dart';
import 'dart:math';


void main() => runApp(FlipCoin());

class FlipCoin extends StatefulWidget {
  @override
  State<FlipCoin> createState() => _FlipCoinState();
}

class _FlipCoinState extends State<FlipCoin> {
  int coinHead = 0;

  Random coinSize = new Random();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'The coin is: ' + (coinHead == 1 ? "head" : "tail"),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.attach_money),
          onPressed: (){
            setState(( ) {
              coinHead = coinSize.nextInt(2);
            });
            print(coinHead);
          },
        ),
      ),
    );
  }
}