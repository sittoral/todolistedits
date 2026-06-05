import 'package:edit_to_do/database/app_repository.dart';
import 'package:edit_to_do/database/todo.dart';

class AddViewModel {
  final AppRepository repo;

  AddViewModel({required this.repo});

  void addTodo(Todo todo) {
    repo.addTodo(todo);
  }

}