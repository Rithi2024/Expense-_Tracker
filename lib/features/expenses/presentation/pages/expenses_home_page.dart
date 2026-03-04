import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:expense_tracker/features/expenses/core/expense_categories.dart';
import 'package:expense_tracker/features/expenses/domain/entities/expense.dart';
import 'package:expense_tracker/features/expenses/presentation/viewmodels/expense_view_model.dart';
import 'package:expense_tracker/features/expenses/presentation/widgets/add_expense_form.dart';
import 'package:expense_tracker/features/expenses/presentation/widgets/analytics_panel.dart';
import 'package:expense_tracker/features/expenses/presentation/widgets/filter_chip_button.dart';
import 'package:expense_tracker/features/expenses/presentation/widgets/home_tab_button.dart';
import 'package:flutter/material.dart';

enum HomeTab { expenses, analytics, addNew }

class ExpensesHomePage extends StatefulWidget {
  final ExpenseViewModel viewModel;

  const ExpensesHomePage({super.key, required this.viewModel});

  @override
  State<ExpensesHomePage> createState() => _ExpensesHomePageState();
}

class _ExpensesHomePageState extends State<ExpensesHomePage> {
  HomeTab _selectedTab = HomeTab.expenses;

  @override
  void initState() {
    super.initState();
    widget.viewModel.load();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;

    return AnimatedBuilder(
      animation: vm,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppThemeColors.background,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: AppThemeColors.background,
            toolbarHeight: 92,
            title: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Expense Tracker',
                  style: TextStyle(fontSize: 28, color: Colors.white),
                ),
                Text(
                  'Manage your personal finances',
                  style: TextStyle(fontSize: 14, color: AppThemeColors.muted),
                ),
              ],
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 20, 10, 12),
              child: Column(
                children: <Widget>[
                  _summaryCard(vm),
                  _tabBar(),
                  const SizedBox(height: 10),
                  Expanded(
                    child: switch (_selectedTab) {
                      HomeTab.expenses => _expensesContent(vm),
                      HomeTab.analytics => _analyticsContent(vm),
                      HomeTab.addNew => SingleChildScrollView(
                        child: AddExpenseForm(onAddExpense: vm.addExpense),
                      ),
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _summaryCard(ExpenseViewModel vm) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[Color(0xFF6366F1), Color(0xFF8B5CF6)],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Total Expenses',
              style: TextStyle(fontSize: 15, color: Color(0xFFC7D2FE)),
            ),
            Text(
              '\$${vm.totalExpenses.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 40, color: Colors.white),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: _summarySmallCard(
                      title: 'This Month',
                      value: '\$${vm.thisMonthExpenses.toStringAsFixed(2)}',
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: _summarySmallCard(
                      title: 'Entries',
                      value: vm.entriesCount.toString(),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _summarySmallCard({required String title, required String value}) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0x1AFFFFFF),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Color(0xFFC7D2FE)),
            ),
            Text(
              value,
              style: const TextStyle(fontSize: 30, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabBar() {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppThemeColors.panel,
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: HomeTabButton(
              label: 'Expenses',
              icon: Icons.receipt_long,
              selected: _selectedTab == HomeTab.expenses,
              onTap: () => setState(() => _selectedTab = HomeTab.expenses),
            ),
          ),
          Expanded(
            child: HomeTabButton(
              label: 'Analytics',
              icon: Icons.bar_chart,
              selected: _selectedTab == HomeTab.analytics,
              onTap: () => setState(() => _selectedTab = HomeTab.analytics),
            ),
          ),
          Expanded(
            child: HomeTabButton(
              label: 'Add New',
              icon: Icons.add_circle,
              selected: _selectedTab == HomeTab.addNew,
              onTap: () => setState(() => _selectedTab = HomeTab.addNew),
            ),
          ),
        ],
      ),
    );
  }

  Widget _expensesContent(ExpenseViewModel vm) {
    final groups = vm.groupedFilteredExpenses;

    if (vm.isBusy && vm.expenses.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: AppThemeColors.primary),
      );
    }

    return Column(
      children: <Widget>[
        _monthSelector(vm),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: vm.categories.map((category) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChipButton(
                  label: category,
                  selected: vm.selectedCategory == category,
                  onTap: () => vm.setCategory(category),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: groups.isEmpty
              ? const Center(
                  child: Text(
                    'No expenses in this filter',
                    style: TextStyle(color: AppThemeColors.muted),
                  ),
                )
              : ListView.builder(
                  itemCount: groups.length,
                  itemBuilder: (context, index) {
                    final group = groups[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                            child: Center(
                              child: Text(
                                _formatDayHeader(group.date),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppThemeColors.muted,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          ...group.items.map(_expenseTile),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _analyticsContent(ExpenseViewModel vm) {
    return Column(
      children: <Widget>[
        _monthSelector(vm),
        const SizedBox(height: 10),
        Expanded(
          child: SingleChildScrollView(
            child: AnalyticsPanel(expenses: vm.analyticsExpenses),
          ),
        ),
      ],
    );
  }

  Widget _monthSelector(ExpenseViewModel vm) {
    final months = vm.availableMonths;

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: months.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _monthChip(
              label: 'All Months',
              selected: vm.selectedMonth == null,
              onTap: () => vm.setMonth(null),
            );
          }

          final month = months[index - 1];
          final selected =
              vm.selectedMonth?.year == month.year &&
              vm.selectedMonth?.month == month.month;

          return _monthChip(
            label: _formatMonth(month),
            selected: selected,
            onTap: () => vm.setMonth(month),
          );
        },
      ),
    );
  }

  Widget _monthChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppThemeColors.primary : AppThemeColors.panel,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppThemeColors.primary : AppThemeColors.panelBorder,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : AppThemeColors.muted,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _expenseTile(Expense item) {
    final style = ExpenseCategories.styleOf(item.category);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppThemeColors.panel,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(style.icon, color: style.color),
        title: Text(
          item.description.isEmpty ? 'No description' : item.description,
          style: const TextStyle(color: Colors.white),
        ),
        subtitle: Text(item.category, style: TextStyle(color: style.color)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              '\$${item.amount.toStringAsFixed(2)}',
              style: TextStyle(
                color: style.color,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            IconButton(
              onPressed: () => widget.viewModel.deleteExpense(item.id),
              icon: const Icon(Icons.delete_outline),
              color: AppThemeColors.muted,
              tooltip: 'Delete',
            ),
          ],
        ),
      ),
    );
  }

  String _formatDayHeader(DateTime date) {
    const weekdays = <String>['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final dayName = weekdays[date.weekday - 1];
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$dayName/$day/$month/$year';
  }

  String _formatMonth(DateTime date) {
    const months = <String>[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.year}';
  }
}
