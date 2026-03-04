import 'package:expense_tracker/features/expenses/domain/repositories/expense_repository.dart';

class DeleteExpense {
  final ExpenseRepository _repository;

  const DeleteExpense(this._repository);

  Future<void> call(String expenseId) {
    return _repository.deleteExpense(expenseId);
  }
}
