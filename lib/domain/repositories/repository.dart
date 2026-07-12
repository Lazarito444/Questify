/// Generic CRUD interface for domain repositories.
abstract class Repository<Entity> {
  /// Returns all entities.
  Future<List<Entity>> getAll();

  /// Returns the entity with [id], or null if not found.
  Future<Entity?> getById(String id);

  /// Persists [entity] (inserts or updates).
  Future<void> save(Entity entity);

  /// Deletes the entity with [id].
  Future<void> delete(String id);
}
