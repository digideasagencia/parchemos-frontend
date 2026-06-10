import 'package:collection/collection.dart';

enum Role {
  NA,
  client,
  admin,
}

enum StatusStore {
  Active,
  Inactive,
}

enum StatusEvents {
  Active,
  Inactive,
}

enum TypeCategorie {
  categorieStore,
  categorieEvent,
}

enum Gender {
  Male,
  Female,
}

enum StatusItem {
  Active,
  Inactive,
}

enum CollectionsSearch {
  Stores,
  Events,
}

enum TypeStore {
  commerce,
  service,
}

enum StatusContestEvents {
  Inactive,
  Open,
  Closed,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (Role):
      return Role.values.deserialize(value) as T?;
    case (StatusStore):
      return StatusStore.values.deserialize(value) as T?;
    case (StatusEvents):
      return StatusEvents.values.deserialize(value) as T?;
    case (TypeCategorie):
      return TypeCategorie.values.deserialize(value) as T?;
    case (Gender):
      return Gender.values.deserialize(value) as T?;
    case (StatusItem):
      return StatusItem.values.deserialize(value) as T?;
    case (CollectionsSearch):
      return CollectionsSearch.values.deserialize(value) as T?;
    case (TypeStore):
      return TypeStore.values.deserialize(value) as T?;
    case (StatusContestEvents):
      return StatusContestEvents.values.deserialize(value) as T?;
    default:
      return null;
  }
}
