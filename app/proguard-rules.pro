# 保留应用入口。
-keep class com.weenas.ktv.KtvApplication { *; }
-keep class com.weenas.ktv.MainActivity { *; }
-keep class com.weenas.ktv.BootReceiver { *; }
-dontwarn edu.umd.cs.findbugs.annotations.SuppressFBWarnings
# JNI resolves FFmpeg callbacks and native entry points by name.
-keep class com.weenas.ktv.player.NativeFfmpegSession { *; }
