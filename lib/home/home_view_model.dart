import 'package:edit_to_do/database/app_repository.dart';
import 'package:edit_to_do/database/todo.dart';
 
class HomeViewModel {
  final AppRepositoryImpl repo;
  List<Todo> todoList = [];
 
  HomeViewModel({required this.repo});
 
  List<Todo> getTodoList() {
    todoList = repo.getTodoList();
    return todoList;
  }
 
  void updateTodoState(int index, bool isDone) {
    repo.updateTodoState(index, isDone);
    todoList = repo.getTodoList();
  }
}
 