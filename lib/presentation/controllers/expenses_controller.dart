import 'package:flutter/material.dart';
import '../../domain/entities/expense.dart';
import '../../domain/usecases/add_expense.dart';
import '../../domain/usecases/get_expenses.dart';
import '../../domain/usecases/delete_expense.dart';
import '../../domain/usecases/update_expense.dart';

class ExpensesController extends ChangeNotifier {
  final GetExpenses getExpenses;
  final AddExpense addExpenseUsecase;
  final DeleteExpense deleteExpenseUsecase;
  final UpdateExpense updateExpenseUsecase;


  List<Expense> expenses = [];

  ExpensesController({
    required this.getExpenses,
    required this.addExpenseUsecase,
    required this.deleteExpenseUsecase,
    required this.updateExpenseUsecase
});

  /// Load all expenses from storage

Future<void> loadExpenses() async {
  expenses = await getExpenses();
  notifyListeners();
}

/// Add a new expense
Future<void> add(
    String title,
    double amount,
    String category,
    ) async {
  await addExpenseUsecase(
    Expense(
      title: title,
      amount: amount,
      category: category,
      date: DateTime.now(),
    ),
  );
  await loadExpenses();
}

// Update an expense by index
Future<void> update(
    int index,
    String title,
    double amount,
    String category,
    ) async {
  await updateExpenseUsecase(
    index,
    Expense(
      title: title,
      amount: amount,
      category: category,
      date: DateTime.now(),
    )
  );
  await loadExpenses();
}

/// Delete an expense by index
Future<void> delete(int index) async {
  await deleteExpenseUsecase(index);
  await loadExpenses();
  }


}