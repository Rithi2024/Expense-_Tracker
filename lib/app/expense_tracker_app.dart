import 'package:expense_tracker/app/app_scroll_behavior.dart';
import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:expense_tracker/features/expenses/presentation/pages/expenses_home_page.dart';
import 'package:expense_tracker/features/expenses/presentation/viewmodels/expense_view_model.dart';
import 'package:flutter/material.dart';

class ExpenseTrackerApp extends StatelessWidget {
  final ExpenseViewModel viewModel;

  const ExpenseTrackerApp({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      scrollBehavior: const AppScrollBehavior(),
      theme: AppTheme.dark(),
      home: ExpensesHomePage(viewModel: viewModel),
    );
  }
}
