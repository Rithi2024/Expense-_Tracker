class CreateExpenseInput {
  final String description;
  final double amount;
  final String category;
  final DateTime date;

  const CreateExpenseInput({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });
}
