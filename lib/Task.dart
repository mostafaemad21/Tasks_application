import 'package:flutter/material.dart';

class Task {
  int? id; 
  String time;
  String title;
  String subtitle;
  IconData icon;
  Color iconColor;
  bool isFavorite;
  bool isDone;

  Task({
    this.id,
    required this.time,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    this.isFavorite = false,
    this.isDone = false,
  });

  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'time': time,
      'title': title,
      'subtitle': subtitle,
      'iconCodePoint': icon.codePoint,
      'iconColorValue': iconColor.value,
      'isFavorite': isFavorite ? 1 : 0,
      'isDone': isDone ? 1 : 0,
    };
  }

  
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      time: map['time'],
      title: map['title'],
      subtitle: map['subtitle'],
      icon: IconData(map['iconCodePoint'], fontFamily: 'MaterialIcons'),
      iconColor: Color(map['iconColorValue']),
      isFavorite: map['isFavorite'] == 1,
      isDone: map['isDone'] == 1,
    );
  }
}