import 'package:json_annotation/json_annotation.dart';

part 'password_entry.g.dart';

@JsonSerializable()
class PasswordEntry {
  final String id;
  final String entryName;
  final String username;
  final String password;
  final DateTime createdAt;
  final DateTime updatedAt;

  PasswordEntry({
    required this.id,
    required this.entryName,
    required this.username,
    required this.password,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PasswordEntry.fromJson(Map<String, dynamic> json) =>
      _$PasswordEntryFromJson(json);

  Map<String, dynamic> toJson() => _$PasswordEntryToJson(this);

  PasswordEntry copyWith({
    String? id,
    String? entryName,
    String? username,
    String? password,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PasswordEntry(
      id: id ?? this.id,
      entryName: entryName ?? this.entryName,
      username: username ?? this.username,
      password: password ?? this.password,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
