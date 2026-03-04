import 'package:expense_tracker/features/expenses/domain/entities/expense.dart';
import 'package:expense_tracker/features/expenses/domain/repositories/expense_repository.dart';

class GetExpenses {
  final ExpenseRepository _repository;

  const GetExpenses(this._repository);

  Future<List<Expense>> call() {
    return _repository.getExpenses();
  }
}
