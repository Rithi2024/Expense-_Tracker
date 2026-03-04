import 'package:expense_tracker/features/expenses/core/expense_categories.dart';
import 'package:expense_tracker/features/expenses/domain/entities/create_expense_input.dart';
import 'package:expense_tracker/features/expenses/domain/entities/expense.dart';
import 'package:expense_tracker/features/expenses/domain/usecases/add_expense.dart';
import 'package:expense_tracker/features/expenses/domain/usecases/delete_expense.dart';
import 'package:expense_tracker/features/expenses/domain/usecases/get_expenses.dart';
import 'package:flutter/foundation.dart';

class ExpenseGroup {
  final DateTime date;
  final List<Expense> items;

  const ExpenseGroup({required this.date, required this.items});
}

class ExpenseViewModel extends ChangeNotifier {
  final GetExpenses _getExpenses;
  final AddExpense _addExpense;
  final DeleteExpense _deleteExpense;

  ExpenseViewModel({
    required GetExpenses getExpenses,
    required AddExpense addExpense,
    required DeleteExpense deleteExpense,
  }) : _getExpenses = getExpenses,
       _addExpense = addExpense,
       _deleteExpense = deleteExpense;

  List<Expense> _expenses = <Expense>[];
  String _selectedCategory = ExpenseCategories.all.first;
  DateTime? _selectedMonth = DateTime(DateTime.now().year, DateTime.now().month);
  bool _isBusy = false;

  List<Expense> get expenses => List<Expense>.unmodifiable(_expenses);
  String get selectedCategory => _selectedCategory;
  DateTime? get selectedMonth => _selectedMonth;
  bool get isBusy => _isBusy;
  List<String> get categories => ExpenseCategories.all;

  Future<void> load() async {
    _isBusy = true;
    notifyListeners();

    _expenses = await _getExpenses();

    _isBusy = false;
    notifyListeners();
  }

  void setCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void setMonth(DateTime? month) {
    final normalized = month == null ? null : DateTime(month.year, month.month);
    final current = _selectedMonth;
    final isSameMonth =
        current?.year == normalized?.year && current?.month == normalized?.month;

    if (isSameMonth) return;
    _selectedMonth = normalized;
    notifyListeners();
  }

  Future<void> addExpense(CreateExpenseInput input) async {
    await _addExpense(input);
    await load();
  }

  Future<void> deleteExpense(String expenseId) async {
    await _deleteExpense(expenseId);
    await load();
  }

  List<Expense> get filteredExpenses {
    Iterable<Expense> filtered = _monthFilteredExpenses(_expenses);
    if (_selectedCategory != ExpenseCategories.all.first) {
      filtered = filtered.where((item) => item.category == _selectedCategory);
    }

    final items = filtered.toList()..sort((a, b) => b.date.compareTo(a.date));
    return items;
  }

  List<ExpenseGroup> get groupedFilteredExpenses {
    final groups = <ExpenseGroup>[];

    for (final expense in filteredExpenses) {
      final dayDate = DateTime(expense.date.year, expense.date.month, expense.date.day);
      if (groups.isEmpty || !_isSameDay(groups.last.date, dayDate)) {
        groups.add(ExpenseGroup(date: dayDate, items: <Expense>[expense]));
      } else {
        groups.last.items.add(expense);
      }
    }

    return groups;
  }

  List<Expense> get analyticsExpenses {
    final items = _monthFilteredExpenses(_expenses).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    return items;
  }

  List<DateTime> get availableMonths {
    final unique = <String, DateTime>{};
    final now = DateTime.now();
    unique['${now.year}-${now.month}'] = DateTime(now.year, now.month);

    for (final expense in _expenses) {
      final monthDate = DateTime(expense.date.year, expense.date.month);
      unique['${monthDate.year}-${monthDate.month}'] = monthDate;
    }

    final months = unique.values.toList()..sort((a, b) => b.compareTo(a));
    return months;
  }

  double get totalExpenses => _expenses.fold(0.0, (sum, item) => sum + item.amount);

  double get thisMonthExpenses {
    final now = DateTime.now();
    return _expenses
        .where((item) => item.date.year == now.year && item.date.month == now.month)
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  int get entriesCount => _expenses.length;

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  Iterable<Expense> _monthFilteredExpenses(List<Expense> source) {
    final selected = _selectedMonth;
    if (selected == null) return source;

    return source.where(
      (item) => item.date.year == selected.year && item.date.month == selected.month,
    );
  }
}
