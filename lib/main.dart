import 'package:expense_tracker/app/expense_tracker_app.dart';
import 'package:expense_tracker/features/expenses/data/repositories/in_memory_expense_repository.dart';
import 'package:expense_tracker/features/expenses/domain/usecases/add_expense.dart';
import 'package:expense_tracker/features/expenses/domain/usecases/delete_expense.dart';
import 'package:expense_tracker/features/expenses/domain/usecases/get_expenses.dart';
import 'package:expense_tracker/features/expenses/presentation/viewmodels/expense_view_model.dart';
import 'package:flutter/widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final repository = InMemoryExpenseRepository();
  final viewModel = ExpenseViewModel(
    getExpenses: GetExpenses(repository),
    addExpense: AddExpense(repository),
    deleteExpense: DeleteExpense(repository),
  );
  runApp(ExpenseTrackerApp(viewModel: viewModel));
}
