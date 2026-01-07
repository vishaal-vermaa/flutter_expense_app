import 'package:flutter/material.dart';
import '../controllers/expenses_controller.dart';
import 'add_expense_page.dart';

class ExpensesPage extends StatefulWidget {
  final ExpensesController controller;

  const ExpensesPage({super.key, required this.controller});

  @override
  State<ExpensesPage> createState() => _ExpensesPageState();
}

class _ExpensesPageState extends State<ExpensesPage> {

  @override
  void initState() {
    super.initState();
    widget.controller.loadExpenses();
    widget.controller.addListener(_onControllerChanged);
  }

  void _onControllerChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChanged);
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final expenses = widget.controller.expenses;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Expenses"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddExpensePage(controller: widget.controller),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: expenses.isEmpty
          ? const Center(child: Text("No expenses yet"))
          : ListView.builder(
        itemCount: expenses.length,
        itemBuilder: (context, index) {
          final e = expenses[index];
          return ListTile(
            title: Text(e.title),
            subtitle: Text("${e.category} • ₹${e.amount}"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => AddExpensePage(
                      controller: widget.controller,
                      editIndex: index,
                    ),
                ),
              );
            },
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                widget.controller.delete(index);
              },
            ),
          );
        },
      ),
    );
  }
}
