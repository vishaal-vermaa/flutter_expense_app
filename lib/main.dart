import 'package:flutter/material.dart';
import '/presentation/pages/expenses_page.dart';
import '/presentation/controllers/expenses_controller.dart';
import '/domain/usecases/add_expense.dart';
import '/domain/usecases/get_expenses.dart';
import '/domain/usecases/delete_expense.dart';
import '/data/repositories/expense_repository_impl.dart';
import '/data/datasources/expense_local_datasource.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'domain/usecases/update_expense.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  final repository = ExpenseRepositoryImpl(ExpenseLocalDatasource());

  final controller = ExpensesController(
    getExpenses: GetExpenses(repository),
    addExpenseUsecase: AddExpense(repository),
    deleteExpenseUsecase: DeleteExpense(repository),
    updateExpenseUsecase: UpdateExpense(repository),
  );

  runApp(MyApp(controller: controller));
}

class MyApp extends StatelessWidget {
  final ExpensesController controller;

  const MyApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ExpensesPage(controller: controller),
    );
  }
}
