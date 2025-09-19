import 'dart:convert';

import 'package:flutter/foundation.dart';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class AuthUser {
  String? email;
  String? accessToken;
  List<String>? roles;
  bool? isAuthenticated = false;
  AuthUser({this.email, this.accessToken, this.roles, this.isAuthenticated});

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
      email: map['email'] != null ? map['email'] as String : null,
      accessToken:
          map['accessToken'] != null ? map['accessToken'] as String : null,
      roles:
          map['roles'] != null
              ? List<String>.from((map['roles'] as List<String>))
              : null,
      isAuthenticated:
          map['isAuthenticated'] != null
              ? map['isAuthenticated'] as bool
              : null,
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
