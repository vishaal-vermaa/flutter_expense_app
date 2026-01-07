import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

class UpdateExpense {
  final ExpenseRepository repository;

  UpdateExpense(this.repository);

  Future<void> call(int index, Expense expense) {
    // business logic
    if(expense.amount <= 0 ) {
      throw Exception("Amount must be greater than zero");
    }

    return repository.updateExpense(index, expense);

  }
}