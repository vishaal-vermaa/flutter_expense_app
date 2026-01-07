import 'package:hive/hive.dart';
import '../models/expense_model.dart';

class ExpenseLocalDatasource {
  static const boxName ='expenseBox';

  Future<Box> _box() async => Hive.openBox(boxName);

  Future<List<ExpenseModel>> getExpenses() async {
    final box = await _box();
    return box.values
        .map((e) => ExpenseModel.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<void> addExpense(ExpenseModel model) async {
    final box = await _box();
    await box.add(model.toMap());
  }

  Future<void> deleteExpense(int index) async {
    final box = await _box();
    await box.deleteAt(index);

  }
  Future<void> updateExpense(int index, ExpenseModel model) async {
    final box = await _box();
    await box.putAt(index, model.toMap());

  }
}