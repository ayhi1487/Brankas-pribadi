# Aturan ProGuard standar untuk WebView lokal
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
