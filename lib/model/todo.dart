import 'package:flutter/material.dart';

class Todo {
  int id; // nuevo
  String title;
  String description;
  bool isCompleted;
  Color bgColor;

  Todo({
    this.id = 0,
    this.title = '',
    this.description = '',
    this.isCompleted = false,
    this.bgColor = const Color(0xFFfff3b0),
  });

  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    isCompleted: json['isCompleted'],
    bgColor: Color(
      json['bgColor'] is int ? json['bgColor'] : int.parse(json['bgColor']),
    ),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'isCompleted': isCompleted,
    'bgColor': bgColor.value.toString(),
  };
}
