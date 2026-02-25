import 'package:flutter/material.dart';

dynamic appBar(String title) => AppBar(
  backgroundColor: Colors.deepOrange,
  centerTitle: true,
  toolbarHeight: 40,
  title: Text(
    title,
    style: TextStyle(
      color: Colors.white,
      fontStyle: .italic,
      fontWeight: .bold,
    ),
  ),
);
