# Flutter Obfuscation
-ignorewarnings
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-keep class io.flutter.embedding.engine.** { *; }
-keep class io.flutter.embedding.android.** { *; }
-keep class io.flutter.embedding.engine.plugins.** { *; }
-keep class io.flutter.plugin.common.** { *; }
-keep class io.flutter.plugin.platform.** { *; }
-keep class io.flutter.plugins.sharedpreferences.** { *; }

# Keep TypeToken and its generic signatures
-keep class com.google.common.reflect.TypeToken { *; }
-keepattributes Signature

# Keep Gson stuff
-keep class com.google.gson.** { *; }
-keepattributes *Annotation*

# Keep classes that use TypeToken
-keepclassmembers class * {
  @com.google.gson.annotations.SerializedName <fields>;
}

# Awesome Notifications specific rules
-keep class me.carda.awesome_notifications.** { *; }
-keep class androidx.core.app.CoreComponentFactory { *; }

# Keep Parcelables
-keep class * implements android.os.Parcelable {
  public static final android.os.Parcelable$Creator *;
}

# Firebase Crashlytics
-keepattributes SourceFile,LineNumberTable
-keep public class * extends java.lang.Exception

# uCrop
-keep class com.yalantis.ucrop.** { *; }
-dontwarn com.yalantis.ucrop.**

# OkHttp
-keep class okhttp3.** { *; }
-dontwarn okhttp3.**