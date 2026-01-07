import '../../domain/entities/expense.dart';
import '../../domain/repositories/expense_repository.dart';
import '../datasources/expense_local_datasource.dart';
import '../models/expense_model.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseLocalDatasource local;

  ExpenseRepositoryImpl(this.local);

  @override
  Future<List<Expense>> getExpenses() async {
    final models = await local.getExpenses();
    return models.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> addExpense(Expense expense) {
    return local.addExpense(ExpenseModel.fromEntity(expense));
  }

  @override
  Future<void> deleteExpense(int index) {
    return local.deleteExpense(index);
  }

  @override
  Future<void> updateExpense(int index, Expense expense) {
    return local.updateExpense(index, ExpenseModel.fromEntity(expense));
  }

}