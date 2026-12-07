# Keep Flutter engine, SQLCipher, and overlay service entrypoints under R8 minify.
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class net.sqlcipher.** { *; }
-keep class flutter.overlay.window.** { *; }
-dontwarn net.sqlcipher.**
