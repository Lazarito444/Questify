/// Port for generating identifiers without binding the domain to a UUID package.
abstract class IdGenerator {
  /// Returns a new identifier that is unique within the application.
  String generate();
}
