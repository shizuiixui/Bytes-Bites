import 'package:hive/hive.dart';

part 'subscription_model.g.dart';

@HiveType(typeId: 2)
class SubscriptionModel extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  double amount;

  @HiveField(2)
  DateTime nextBillingDate;

  SubscriptionModel({
    required this.name,
    required this.amount,
    required this.nextBillingDate,
  });

  int get daysUntilDue {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dueDate = DateTime(nextBillingDate.year, nextBillingDate.month, nextBillingDate.day);
    return dueDate.difference(today).inDays;
  }

  /// Calculates the next billing date one month after [nextBillingDate],
  /// clamping to the last day of the target month (e.g., Jan 31 -> Feb 28/29).
  DateTime get nextMonthBillingDate {
    int targetYear = nextBillingDate.year;
    int targetMonth = nextBillingDate.month + 1;
    if (targetMonth > 12) {
      targetMonth = 1;
      targetYear += 1;
    }
    final int lastDayOfTargetMonth = DateTime(targetYear, targetMonth + 1, 0).day;
    final int clampedDay = nextBillingDate.day > lastDayOfTargetMonth
        ? lastDayOfTargetMonth
        : nextBillingDate.day;
    return DateTime(targetYear, targetMonth, clampedDay);
  }
}