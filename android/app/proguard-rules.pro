# Shrinker rules for release builds.
#
# The ads SDK (google_mobile_ads -> play-services-ads) uses WorkManager,
# whose Room database WorkDatabase_Impl is created by reflection at app
# start. Without these rules R8 removes its constructor and the app closes
# before Flutter starts ("Failed to create an instance of
# androidx.work.impl.WorkDatabase").
-keep class * extends androidx.room.RoomDatabase { <init>(); }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }
