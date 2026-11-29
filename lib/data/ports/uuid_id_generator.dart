import 'package:questify/domain/ports/id_generator.dart';
import 'package:uuid/uuid.dart';

/// [IdGenerator] backed by UUID v7, keeping the dependency out of the domain.
class UuidIdGenerator implements IdGenerator {
  static const _uuid = Uuid();

  /// Creates a generator; UUID v7 ids sort chronologically.
  const UuidIdGenerator();

  @override
  String generate() => _uuid.v7();
}
