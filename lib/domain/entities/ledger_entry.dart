import 'package:questify/domain/enums/entry_type.dart';

/// An append-only entry in the coin ledger.
///
/// Balance is always computed as SUM(finalAmount) across all rows.
class LedgerEntry {
  /// Unique identifier.
  final String id;

  /// The task that triggered this entry, if any.
  final String? taskId;

  /// The reward that triggered this entry, if any.
  final String? rewardId;

  /// Category of the transaction.
  final EntryType entryType;

  /// Raw coin amount before multiplier.
  final int baseAmount;

  /// Net coin change applied to the balance.
  ///
  /// Positive for task completions, negative for purchases.
  final int finalAmount;

  /// Streak multiplier applied (1.0 for non-task entries).
  final double appliedMultiplier;

  /// UTC timestamp of when this entry was created.
  final DateTime createdAt;

  /// Creates an entry; [finalAmount] is already signed, with [taskId] or
  /// [rewardId] identifying the event that caused it.
  const LedgerEntry({
    required this.id,
    required this.entryType,
    required this.baseAmount,
    required this.finalAmount,
    required this.appliedMultiplier,
    required this.createdAt,
    this.taskId,
    this.rewardId,
  });

  /// Serializes the entry for backups.
  Map<String, dynamic> toJson() => {
    'id': id,
    'taskId': taskId,
    'rewardId': rewardId,
    'entryType': entryType.name,
    'baseAmount': baseAmount,
    'finalAmount': finalAmount,
    'appliedMultiplier': appliedMultiplier,
    'createdAt': createdAt.toUtc().toIso8601String(),
  };

  /// Restores an entry written by [toJson].
  factory LedgerEntry.fromJson(Map<String, dynamic> json) => LedgerEntry(
    id: json['id'] as String,
    taskId: json['taskId'] as String?,
    rewardId: json['rewardId'] as String?,
    entryType: EntryType.values.firstWhere((e) => e.name == json['entryType'], orElse: () => EntryType.taskCompletion),
    baseAmount: (json['baseAmount'] as num?)?.toInt() ?? 0,
    finalAmount: (json['finalAmount'] as num?)?.toInt() ?? 0,
    appliedMultiplier: (json['appliedMultiplier'] as num?)?.toDouble() ?? 1.0,
    createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
  );
}
