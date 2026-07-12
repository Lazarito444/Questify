/// The type of a task, determining its scheduling and reward behavior.
enum TaskType {
  /// A task that is completed once and does not repeat.
  oneTime,

  /// A task that repeats daily with streak tracking.
  habit,
}
