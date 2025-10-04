// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordEntry _$PasswordEntryFromJson(Map<String, dynamic> json) =>
    PasswordEntry(
      id: json['id'] as String,
      entryName: json['entryName'] as String,
      username: json['username'] as String,
      password: json['password'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$PasswordEntryToJson(PasswordEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'entryName': instance.entryName,
      'username': instance.username,
      'password': instance.password,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
