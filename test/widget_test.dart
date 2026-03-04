// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracker/app/expense_tracker_app.dart';
import 'package:expense_tracker/features/expenses/data/repositories/in_memory_expense_repository.dart';
import 'package:expense_tracker/features/expenses/domain/usecases/add_expense.dart';
import 'package:expense_tracker/features/expenses/domain/usecases/delete_expense.dart';
import 'package:expense_tracker/features/expenses/domain/usecases/get_expenses.dart';
import 'package:expense_tracker/features/expenses/presentation/viewmodels/expense_view_model.dart';

void main() {
  testWidgets('App renders expense tracker header', (
    WidgetTester tester,
  ) async {
    final repository = InMemoryExpenseRepository();
    final viewModel = ExpenseViewModel(
      getExpenses: GetExpenses(repository),
      addExpense: AddExpense(repository),
      deleteExpense: DeleteExpense(repository),
    );

    await tester.pumpWidget(ExpenseTrackerApp(viewModel: viewModel));
    await tester.pump();

    expect(find.text('Expense Tracker'), findsOneWidget);
  });
}
