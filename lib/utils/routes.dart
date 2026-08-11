// ignore: unused_import
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:levelup/login.dart';
import 'package:levelup/registration.dart';
import 'package:levelup/home.dart';
import 'package:levelup/profile.dart';
import 'package:levelup/history.dart';

var routes = [
  GetPage(name: "/", page: () => LoginScreen()),
  GetPage(name: "/register", page: () => RegisterScreen()),
  GetPage(name: "/home", page: () => HomeScreen()),
  GetPage(name: "/profile", page: () => UserProfile()),
  GetPage(name: "/history", page: () => UserHistory()),
];
