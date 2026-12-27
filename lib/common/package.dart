import 'dart:ffi';
import 'dart:io';

import 'package:package_info_plus/package_info_plus.dart';

String get _platformName => Platform.operatingSystem;

String get _arch {
  final abi = Abi.current();
  if (Platform.isAndroid) {
    if (abi == Abi.androidArm64) return 'arm64-v8a';
    if (abi == Abi.androidArm) return 'armeabi-v7a';
    if (abi == Abi.androidX64) return 'x86_64';
    if (abi == Abi.androidIA32) return 'x86';
    return 'unknown';
  }
  if (abi == Abi.windowsX64 || abi == Abi.macosX64 || abi == Abi.linuxX64) {
    return 'amd64';
  }
  if (abi == Abi.windowsArm64 ||
      abi == Abi.macosArm64 ||
      abi == Abi.linuxArm64) {
    return 'arm64';
  }
  if (abi == Abi.windowsIA32 || abi == Abi.linuxIA32) return 'x86';
  if (abi == Abi.linuxRiscv64) return 'riscv64';
  return 'unknown';
}

/// `<platform>-<arch>`, e.g. `windows-amd64`, `android-arm64-v8a`.
String get platformArch => '$_platformName-$_arch';

extension PackageInfoExtension on PackageInfo {
  String get ua => 'ILoveU-Meta/$version/$platformArch';
}
