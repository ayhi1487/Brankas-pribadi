# BrankasPribadi — Proyek Android (Siap Build APK)

Paket ini berisi proyek Android lengkap yang membungkus aplikasi web **BrankasPribadi** (`app/src/main/assets/index.html`) lengkap dengan izin kamera (`CAMERA`), dukungan unggah file/galeri, serta penyimpanan lokal `DOM Storage`.

## Cara 1: Build APK dengan Android Studio (Paling Mudah)
1. Ekstrak file ZIP ini.
2. Buka **Android Studio** -> pilih **Open** -> arahkan ke folder `brankas_pribadi_android`.
3. Tunggu proses Gradle Sync selesai (memerlukan koneksi internet pertama kali).
4. Klik menu **Build** -> **Build Bundle(s) / APK(s)** -> **Build APK(s)**.
5. File `.apk` akan tersedia di:
   `app/build/outputs/apk/debug/app-debug.apk`

## Cara 2: Build APK Otomatis via GitHub Actions (Tanpa Install Android Studio)
1. Buat repository baru di GitHub dan unggah seluruh isi folder ini (termasuk folder `.github/workflows/build-apk.yml`).
2. Buka tab **Actions** -> pilih **Build Android APK** -> klik **Run workflow**.
3. Setelah selesai, unduh file `BrankasPribadi-debug-apk` dari bagian **Artifacts**.

## Cara 3: Build via Capacitor CLI
Jika Anda ingin menggunakan ekosistem Capacitor:
```bash
npm install
npx cap add android
npx cap sync android
npx cap open android
```

## Catatan Penting
- Izin **Kamera** sudah dikonfigurasi di `AndroidManifest.xml` dan diminta otomatis saat Anda menekan tombol **Buka Kamera**.
- Seluruh data dan foto disimpan secara lokal di perangkat (`localStorage` WebView). Gunakan fitur **Cadangkan (.json)** di dalam aplikasi sebelum menghapus/menginstal ulang APK.
