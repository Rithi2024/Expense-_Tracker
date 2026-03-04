import 'package:expense_tracker/features/expenses/domain/entities/expense.dart';
import 'package:expense_tracker/features/expenses/domain/repositories/expense_repository.dart';

class InMemoryExpenseRepository implements ExpenseRepository {
  final List<Expense> _store;

  InMemoryExpenseRepository({List<Expense>? seedData})
    : _store = List<Expense>.from(seedData ?? const <Expense>[]);

  @override
  Future<List<Expense>> getExpenses() async {
    return List<Expense>.unmodifiable(_store);
  }

  @override
  Future<void> addExpense(Expense expense) async {
    _store.add(expense);
  }

  @override
  Future<void> deleteExpense(String expenseId) async {
    _store.removeWhere((item) => item.id == expenseId);
  }
}
