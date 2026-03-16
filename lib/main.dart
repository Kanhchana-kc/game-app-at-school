
import 'package:flutter/material.dart';

// 1. Define a simple model for a Todo item
class Todo {
  String id;
  String title;
  bool isDone;

  Todo({required this.id, required this.title, this.isDone = false});
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false, // Removes the debug banner
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Todo List CRUD'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // 2. The List to store data (The "Database")
  final List<Todo> _todos = [];
  final TextEditingController _textFieldController = TextEditingController();

  // --- CRUD OPERATIONS ---

  // Create
  void _addTodoItem(String title) {
    if (title.isNotEmpty) {
      setState(() {
        _todos.add(Todo(
          id: DateTime.now().toString(), // Simple unique ID
          title: title,
        ));
      });
      _textFieldController.clear();
    }
  }

  // Update (Edit Title)
  void _editTodoItem(Todo todo, String newTitle) {
    setState(() {
      todo.title = newTitle;
    });
  }

  // Update (Toggle Complete)
  void _toggleTodoItem(Todo todo) {
    setState(() {
      todo.isDone = !todo.isDone;
    });
  }

  // Delete
  void _deleteTodoItem(String id) {
    setState(() {
      _todos.removeWhere((item) => item.id == id);
    });
  }

  // --- UI DIALOGS ---

  // Dialog to Add or Edit
  Future<void> _displayDialog({Todo? todoToEdit}) async {
    // If editing, pre-fill the text box
    if (todoToEdit != null) {
      _textFieldController.text = todoToEdit.title;
    } else {
      _textFieldController.clear();
    }

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(todoToEdit == null ? 'Add a new todo' : 'Edit todo'),
          content: TextField(
            controller: _textFieldController,
            decoration: const InputDecoration(hintText: "Enter task here"),
            autofocus: true,
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
                _textFieldController.clear();
              },
            ),
            FilledButton(
              child: Text(todoToEdit == null ? 'Add' : 'Save'),
              onPressed: () {
                Navigator.of(context).pop();
                if (todoToEdit == null) {
                  _addTodoItem(_textFieldController.text);
                } else {
                  _editTodoItem(todoToEdit, _textFieldController.text);
                }
              },
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: _todos.isEmpty
          ? const Center(child: Text("No items yet. Add one!"))
          : ListView.builder(
        itemCount: _todos.length,
        itemBuilder: (context, index) {
          final todo = _todos[index];
          return Dismissible(
            // Uniquely identifies the item for animations
            key: Key(todo.id),
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20.0),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            direction: DismissDirection.endToStart,
            onDismissed: (direction) {
              _deleteTodoItem(todo.id);
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${todo.title} deleted')));
            },
            child: ListTile(
              leading: Checkbox(
                value: todo.isDone,
                onChanged: (bool? value) {
                  _toggleTodoItem(todo);
                },
              ),
              title: Text(
                todo.title,
                style: TextStyle(
                  decoration:
                  todo.isDone ? TextDecoration.lineThrough : null,
                  color: todo.isDone ? Colors.grey : Colors.black,
                ),
              ),
              // UPDATED: Trailing now contains a Row with both buttons
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () => _displayDialog(todoToEdit: todo),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      _deleteTodoItem(todo.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${todo.title} deleted')),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _displayDialog(),
        tooltip: 'Add Todo',
        child: const Icon(Icons.add),
      ),
    );
  }

}
