import 'package:flutter/material.dart';

import '../models/todo_model.dart';

class TodoProvider with ChangeNotifier {
  List<TodoModel> todos = [];

  void addTodo(TodoModel todo) {
    todos.add(todo);
    notifyListeners();
  }

  void editTodo(int index,String newName){
    todos[index].name = newName;
    notifyListeners();
  }

  void removeTodo(int index) {
    todos.removeAt(index);
    notifyListeners();
  }
}
