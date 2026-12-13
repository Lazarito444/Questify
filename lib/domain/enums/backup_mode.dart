/// How an imported backup is combined with the current data.
enum BackupMode {
  /// Add records whose ids are not present yet; existing records win.
  merge,

  /// Delete every task, reward, completion and ledger entry, then import.
  replace,
}
