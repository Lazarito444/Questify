/// Generic CRUD interface for data sources.
abstract class Datasource<T> {
  /// Returns all entries.
  Future<List<T>> getAll();

  /// Returns the entry with [id], or null if not found.
  Future<T?> getById(String id);

  /// Inserts [entry].
  Future<void> insert(T entry);

  /// Replaces an existing entry identified by [entry]'s primary key.
  ///
  /// Performs an upsert — inserts if no matching row exists.
  Future<void> update(T entry);

  /// Deletes the entry with [id].
  Future<void> delete(String id);
}
