import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/models/todo_model.dart';
import 'package:state_management/providers/todo_provider.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController todoController = TextEditingController();

  final FocusNode _focusNode = FocusNode();

  int? editingIndex;

  @override
  void initState() {
    super.initState();
    getList();
  }

  void getList() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add TODO"), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: todoController,
                    focusNode: _focusNode,
                    decoration: InputDecoration(
                      hintText: "Enter Todo Here",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () async {
                    if (todoController.text.trim().isNotEmpty) {
                      if (editingIndex != null) {
                        context.read<TodoProvider>().editTodo(
                          editingIndex!,
                          todoController.text,
                        );
                        editingIndex = null;
                      } else {
                        context.read<TodoProvider>().addTodo(
                          TodoModel(name: todoController.text),
                        );
                      }
                      todoController.clear();
                    }
                  },
                  icon: Icon(Icons.add),
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer<TodoProvider>(
              builder: (BuildContext context, provider, child) {
                return ListView.builder(
                  itemCount: context.read<TodoProvider>().todos.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(provider.todos[index].name),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              _focusNode.requestFocus();
                              todoController.text = provider.todos[index].name;
                              editingIndex = index;
                            },
                            icon: Icon(Icons.edit),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<TodoProvider>().removeTodo(index);
                            },
                            icon: Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
