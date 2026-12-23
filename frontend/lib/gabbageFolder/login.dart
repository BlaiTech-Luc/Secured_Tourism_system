import 'dart:io';

import 'package:flutter/material.dart';
//import 'dart:core';
void main(){
  String firstName = 'John';
  var lastName = 'Smirth';
  String address = "USA";
  int age = 20;
  double height = 2.5;
  bool isMarried =  false;

  print('Name is $firstName $lastName');
  print('Address is $address');
  print('Age is $age');
  print('Height is $height');
  print('Married status is $isMarried');

  List<int> myList = [1, 2, 3];
      myList.add(4);
      print()

  newFunction();
  //playfulFuncion();

  const pi = 3.14159;
  print("Pi is ${pi.toStringAsFixed(2)}");


List<int> numbers = [1, 2, 3, 4];
List<int> doubled = numbers.map((num) => num * 3).toList();
print(doubled);
print(numbers);


}

void newFunction(){
  print("Enter your name: ");
  String ? name = stdin.readLineSync();
  if(name != null){
    print("Hello $name");
  }
}


