/// The category of a ledger entry, describing what triggered the transaction.
enum EntryType {
  /// Coins earned by completing a task.
  taskCompletion,

  /// Coins spent on a reward in the shop.
  shopPurchase,

  /// A streak freeze consumed to avoid resetting a habit streak.
  freeze,
}
