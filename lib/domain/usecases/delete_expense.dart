import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

class DeleteExpense {
  final ExpenseRepository repository;

  DeleteExpense(this.repository);

  Future<void> call(int index) {
    return repository.deleteExpense(index);
  }
}
