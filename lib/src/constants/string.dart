import 'dart:io' show Platform;

const newLineN = '\n';
const newLineRN = '\r\n';

/// A platform depended line separator.
String get newLine => Platform.isWindows ? '\r\n' : '\n';
