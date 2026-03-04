import 'package:expense_tracker/features/expenses/domain/entities/create_expense_input.dart';
import 'package:expense_tracker/features/expenses/domain/entities/expense.dart';
import 'package:expense_tracker/features/expenses/domain/repositories/expense_repository.dart';

class AddExpense {
  final ExpenseRepository _repository;

  const AddExpense(this._repository);

  Future<void> call(CreateExpenseInput input) {
    final expense = Expense(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      description: input.description,
      amount: input.amount,
      category: input.category,
      date: input.date,
    );

    return _repository.addExpense(expense);
  }
}
