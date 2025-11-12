# Ignore missing optional window/sidecar/extension classes
-dontwarn androidx.window.**
-dontwarn androidx.window.sidecar.**
-dontwarn androidx.window.extensions.**
-keep class androidx.window.** { *; }
-keep class androidx.window.sidecar.** { *; }
-keep class androidx.window.extensions.** { *; }
