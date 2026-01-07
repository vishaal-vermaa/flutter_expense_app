import 'package:flutter/material.dart';
import '../controllers/expenses_controller.dart';

class AddExpensePage extends StatefulWidget {
  final ExpensesController controller;
  final int? editIndex; // null = add, not null = edit

  const AddExpensePage({
    super.key,
    required this.controller,
    this.editIndex,
  });

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();

  String selectedCategory = "Food";

  final categories = ["Food", "Travel", "Shopping", "Bills", "Other"];

  @override
  void initState() {
    super.initState();

    // if edting, prefill the fields
    if (widget.editIndex != null) {
      final e = widget.controller.expenses[widget.editIndex!];
      titleController.text = e.title;
      amountController.text = e.amount.toString();
      selectedCategory = e.category;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.editIndex != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit? "Edit Expense" : "Add Expense"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Amount",
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedCategory,
              items: categories
                  .map(
                    (c) => DropdownMenuItem(
                  value: c,
                  child: Text(c),
                ),
              )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
              decoration: const InputDecoration(
                labelText: "Category",
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final title = titleController.text.trim();
                  final amount = double.tryParse(amountController.text);

                  if (title.isEmpty || amount == null) return;

                  if (isEdit) {
                    await widget.controller.update(
                      widget.editIndex!,
                      title,
                      amount,
                      selectedCategory,


                    );

                  } else {
                    await widget.controller.add(
                    title,
                    amount,
                    selectedCategory,
                    );
                  }
                  Navigator.pop(context);
                },
                child: Text( isEdit ? "Update" : "Save"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
