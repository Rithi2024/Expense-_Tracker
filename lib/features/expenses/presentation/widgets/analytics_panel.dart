import 'dart:math' as math;

import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:expense_tracker/features/expenses/core/expense_categories.dart';
import 'package:expense_tracker/features/expenses/domain/entities/expense.dart';
import 'package:flutter/material.dart';

class AnalyticsPanel extends StatelessWidget {
  final List<Expense> expenses;

  const AnalyticsPanel({super.key, required this.expenses});

  @override
  Widget build(BuildContext context) {
    final totals = <String, double>{};
    for (final expense in expenses) {
      totals[expense.category] = (totals[expense.category] ?? 0.0) + expense.amount;
    }

    final rows = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final totalAmount = rows.fold(0.0, (sum, entry) => sum + entry.value);

    return Container(
      margin: const EdgeInsets.only(top: 12),
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppThemeColors.panel,
        borderRadius: BorderRadius.circular(12),
      ),
      child: rows.isEmpty
          ? const Text(
              'No expenses yet',
              style: TextStyle(color: AppThemeColors.muted, fontSize: 16),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'Spending by Category',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                Center(
                  child: SizedBox(
                    width: 210,
                    height: 210,
                    child: Stack(
                      alignment: Alignment.center,
                      children: <Widget>[
                        CustomPaint(
                          size: const Size.square(210),
                          painter: _DonutChartPainter(rows: rows, totalAmount: totalAmount),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const Text(
                              'Total',
                              style: TextStyle(
                                color: AppThemeColors.muted,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              '\$${totalAmount.toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ...rows.map((entry) {
                  final percent = totalAmount == 0
                      ? 0.0
                      : (entry.value / totalAmount).clamp(0.0, 1.0).toDouble();
                  final color = ExpenseCategories.styleOf(entry.key).color;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                entry.key,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Text(
                              '${(percent * 100).toStringAsFixed(1)}%',
                              style: const TextStyle(
                                color: AppThemeColors.muted,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              '\$${entry.value.toStringAsFixed(2)}',
                              style: TextStyle(color: color, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(999),
                          child: LinearProgressIndicator(
                            value: percent,
                            minHeight: 8,
                            backgroundColor: AppThemeColors.panelBorder,
                            color: color,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
    );
  }
}

class _DonutChartPainter extends CustomPainter {
  final List<MapEntry<String, double>> rows;
  final double totalAmount;

  _DonutChartPainter({required this.rows, required this.totalAmount});

  @override
  void paint(Canvas canvas, Size size) {
    if (rows.isEmpty || totalAmount <= 0) return;

    const strokeWidth = 28.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide / 2) - (strokeWidth / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    const gapRadians = 0.04;
    var startAngle = -math.pi / 2;

    for (final entry in rows) {
      final ratio = entry.value / totalAmount;
      var sweepAngle = ratio * 2 * math.pi;
      if (sweepAngle > gapRadians) {
        sweepAngle -= gapRadians;
      }

      paint.color = ExpenseCategories.styleOf(entry.key).color;
      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      startAngle += ratio * 2 * math.pi;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutChartPainter oldDelegate) {
    return oldDelegate.totalAmount != totalAmount || oldDelegate.rows != rows;
  }
}
