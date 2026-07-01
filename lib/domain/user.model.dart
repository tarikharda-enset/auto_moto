import 'dart:convert';

import 'package:flutter/foundation.dart';

class AuthUser {
  final String? email;
  final String? accessToken;
  final List<String>? roles;
  final bool isAuthenticated;

  const AuthUser({
    this.email,
    this.accessToken,
    this.roles,
    this.isAuthenticated = false,
  });

  AuthUser copyWith({
    String? email,
    String? accessToken,
    List<String>? roles,
    bool? isAuthenticated,
  }) {
    return AuthUser(
      email: email ?? this.email,
      accessToken: accessToken ?? this.accessToken,
      roles: roles ?? this.roles,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'accessToken': accessToken,
      'roles': roles,
      'isAuthenticated': isAuthenticated,
    };
  }

  factory AuthUser.fromMap(Map<String, dynamic> map) {
    return AuthUser(
      email: map['email'] as String?,
      accessToken: map['accessToken'] as String?,
      roles: map['roles'] != null
          ? List<String>.from(map['roles'] as List)
          : null,
      isAuthenticated: map['isAuthenticated'] as bool? ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory AuthUser.fromJson(String source) =>
      AuthUser.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AuthUser(email: $email, accessToken: $accessToken, roles: $roles, isAuthenticated: $isAuthenticated)';
  }

  @override
  bool operator ==(covariant AuthUser other) {
    if (identical(this, other)) return true;

    return other.email == email &&
        other.accessToken == accessToken &&
        listEquals(other.roles, roles) &&
        other.isAuthenticated == isAuthenticated;
  }

  @override
  int get hashCode {
    return email.hashCode ^
        accessToken.hashCode ^
        roles.hashCode ^
        isAuthenticated.hashCode;
  }
}
