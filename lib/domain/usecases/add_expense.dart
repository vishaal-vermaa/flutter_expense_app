import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

class AddExpense {
  final ExpenseRepository repository;

  AddExpense(this.repository);

  Future<void> call(Expense expense) {
    //Business logic
    if(expense.amount <= 0 ) {
      throw Exception("Amount must be greater than zero");
    }

    return repository.addExpense(expense);
  }
}