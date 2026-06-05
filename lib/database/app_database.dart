import 'todo.dart';
import 'package:hive/hive.dart';
 
class AppDatabase {
 
  final Box box = Hive.box('todoBox');
 
  List<Todo> _todoList = [];
 
  AppDatabase() {
    loadTodos();
  }
 
  void loadTodos() {
    final data = box.get('todos', defaultValue: []);
 
    _todoList = List<Map>.from(data).map((e) {
      return Todo(
        id: e['id'],
        title: e['title'],
        isDone: e['isDone'],
        createdAt: e['createdAt'],
      );
    }).toList();
  }
 
  void saveTodos() {
    final data = _todoList.map((todo) {
      return {
        "id": todo.id,
        "title": todo.title,
        "isDone": todo.isDone,
        "createdAt": todo.createdAt
      };
    }).toList();
 
    box.put('todos', data);
  }
 
  void addTodo(Todo todo) {
    _todoList.insert(0, todo);
    saveTodos();
  }
 
  List<Todo> getTodoList() {
    return _todoList;
  }
 
  void updateTodo(int index, Todo todo) {
    _todoList[index] = todo;
    saveTodos();
  }
 
  void updateTodoState(int index, bool isDone) {
    final todo = _todoList[index];
    _todoList[index] = Todo(
      id: todo.id,
      title: todo.title,
      isDone: isDone,
      createdAt: todo.createdAt,
    );
    saveTodos();
  }
 
  void deleteTodo(int index) {
    _todoList.removeAt(index);
    saveTodos();
  }
}