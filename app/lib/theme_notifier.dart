import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. สรางคลาส Notifier เพื่อเก็บ Logic
class ThemeNotifier extends Notifier<ThemeMode> {
// กําหนดคาเริ่มตนเปน Light Mode
  @override
  ThemeMode build() => ThemeMode.light;
  // ฟงกชันสลับสถานะ
  void toggleTheme() {
    state = (state == ThemeMode.light) ? ThemeMode.dark : ThemeMode.light;
  }
}

// 2. ประกาศ NotifierProvider เพื่อใหภายนอกเรียกใชex
final themeProvider = NotifierProvider<ThemeNotifier, ThemeMode>(ThemeNotifier.new);