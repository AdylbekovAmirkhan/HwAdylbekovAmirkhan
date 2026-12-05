import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'model.dart';

class Repository{
  final Dio _dio = Dio();

  Future<TodoModel> getTodo() async {
    final Response response = await _dio.get("https://dummyjson.com/todos/2");
    return TodoModel.fromJson(response.data);
  }
}