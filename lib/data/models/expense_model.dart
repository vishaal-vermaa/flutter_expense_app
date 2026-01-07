import '../../domain/entities/expense.dart';

class ExpenseModel {
  final String title;
  final double amount;
  final String category;
  final int date;

  ExpenseModel({
    required this.title,
    required this.amount,
    required this.category,
    required this.date
});

  // Convert Entity to Model (for DB)

factory ExpenseModel.fromEntity(Expense expense) {
  return ExpenseModel(
    title: expense.title,
    amount: expense.amount,
    category: expense.category,
    date: expense.date.millisecondsSinceEpoch
  );
}

// Convert Model to Entity ( for app logic )

Expense toEntity() {
  return Expense(
    title: title,
    amount: amount,
    category: category,
    date: DateTime.fromMillisecondsSinceEpoch(date)
  );
}

// Convert Model to Map ( for Hive)

Map<String, dynamic> toMap() => {
  'title': title,
  'amount': amount,
  'category': category,
  'date': date
};

// Convert Map to Model ( for Hive)

factory ExpenseModel.fromMap(Map map) {
  return ExpenseModel(
      title: map['title'],
      amount: map['amount'],
      category: map['category'],
      date: map['date'],

  );


}
}