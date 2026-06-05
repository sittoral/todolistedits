import 'package:flutter/material.dart';
import 'package:edit_to_do/add/add_page.dart';
import 'package:edit_to_do/database/app_database.dart';
import 'package:edit_to_do/database/app_repository.dart';
import 'package:edit_to_do/detail/detail_page.dart';
import 'home_view_model.dart';
import 'package:edit_to_do/settings/settings_page.dart';
 
class MyHomePage extends StatefulWidget {
  final bool isDarkTheme;
  final Function(bool) onThemeChanged;
 
  const MyHomePage({
    super.key,
    required this.isDarkTheme,
    required this.onThemeChanged,
  });
 
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
 
class _MyHomePageState extends State<MyHomePage> {
  late final HomeViewModel vm;
  late final AppDatabase db;
 
  @override
  void initState() {
    super.initState();
    print("Home Page - initState");
    db = AppDatabase();
    final repo = AppRepositoryImpl(db: db);
    vm = HomeViewModel(repo: repo);
    vm.getTodoList();
  }
 
  @override
  Widget build(BuildContext context) {
    print("Home Page - build");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Мои задачи"),
        actions: [
          IconButton(
            onPressed: _navigateToSettingsPage,
            icon: const Icon(Icons.settings),
          )
        ],
      ),
      body: ListView.builder(
        itemCount: vm.todoList.length,
        itemBuilder: (context, index) {
          final todo = vm.todoList[index];
          return ListTile(
            leading: Checkbox(
              value: todo.isDone,
              onChanged: (bool? value) {
                if (value != null) {
                  vm.updateTodoState(index, value);
                  setState(() {});
                }
              },
            ),
            title: Text(
              todo.title,
              style: TextStyle(
                decoration: todo.isDone
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
                color: todo.isDone ? Colors.grey : null,
              ),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _navigateToDetailPage(index),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddPage,
        tooltip: 'Добавить задачу',
        child: const Icon(Icons.add),
      ),
    );
  }
 
  @override
  void dispose() {
    super.dispose();
    print("Home Page - dispose");
  }
 
  void _navigateToAddPage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddPage(database: db)),
    );
    if (result != null) {
      print("Добавлено: $result");
      setState(() {
        vm.getTodoList();
      });
    }
  }
 
  void _navigateToDetailPage(int index) async {
    final todo = vm.todoList[index];
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(
          database: db,
          todo: todo,
          index: index,
        ),
      ),
    );
    if (result != null) {
      print("Результат: $result");
      setState(() {
        vm.getTodoList();
      });
    }
  }
 
  void _navigateToSettingsPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SettingsPage(
          isDarkTheme: widget.isDarkTheme,
          onThemeChanged: widget.onThemeChanged,
        ),
      ),
    );
  }
}