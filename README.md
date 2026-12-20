# Taskara — Papan Tugas Kuliah

Aplikasi manajemen tugas kuliah berbentuk papan Kanban (Belum / Dikerjakan /
Selesai), dengan daftar prioritas otomatis dan penyimpanan lokal (SQLite via
`sqflite`) sehingga data tetap ada setelah aplikasi ditutup.

## Cara menjalankan

Kode ini hanya berisi `pubspec.yaml` dan folder `lib/`. Folder platform
(`android/`, `ios/`, dst.) belum ada karena dibuat otomatis oleh Flutter SDK,
yang tidak tersedia di lingkungan tempat kode ini ditulis. Jalankan di
komputermu:

```bash
# di dalam folder project ini (yang sudah berisi pubspec.yaml & lib/)
flutter create .          # membuat folder android/, ios/, dll — tidak akan menimpa lib/ atau pubspec.yaml milikmu
flutter pub get
flutter run
```

Jika `flutter create .` menanyakan/menimpa `pubspec.yaml`, cukup jalankan
`git checkout pubspec.yaml` setelahnya atau salin ulang dependency di bawah.

**Cek versi SDK:** jalankan `flutter --version` dan `flutter doctor`.
Project ini memakai fitur Dart 3 (`switch` modern, `sealed`-free pattern
sederhana) dan `DragTarget.onWillAcceptWithDetails` / `onAcceptWithDetails`,
yang butuh **Flutter 3.19+ (Dart SDK ≥ 3.3)**. Kalau `flutter doctor`
menunjukkan versi lebih lama, jalankan `flutter upgrade` dulu.

## Struktur kode

```
lib/
  models/            Course, Task, BoardColumn (enum 3 kolom)
  services/
    database_service.dart     penyimpanan lokal SQLite (CRUD)
    priority_calculator.dart  rumus skor & urutan daftar prioritas
  providers/
    app_state.dart   state management (provider) + jembatan ke database
  screens/
    home_screen.dart     bottom nav: Papan / Prioritas / Mata Kuliah
    board_screen.dart    papan 3 kolom + drag & drop antarkolom (bonus)
    priority_screen.dart daftar prioritas + filter mata kuliah
    courses_screen.dart  CRUD mata kuliah
  widgets/
    task_card.dart, task_form_dialog.dart, course_form_dialog.dart
```

## Aturan bisnis yang diimplementasikan (`priority_calculator.dart`)

- Tugas di kolom **Selesai** tidak masuk daftar prioritas.
- `skor = bobot / sisaHari`, dibulatkan 2 desimal. Jika deadline hari ini,
  `sisaHari = 1`.
- Tugas yang melewati deadline & belum selesai → status **Terlambat**,
  selalu ditampilkan paling atas (di atas tugas skor berapa pun) — cocok
  dengan contoh uji "bobot 1 terlambat tetap di atas skor 3,00".
- Jika skor sama, tugas dengan deadline lebih dekat naik ke atas.
- **Asumsi tambahan** (tidak dirinci di soal): di antara sesama tugas
  Terlambat, yang paling lama lewat deadline ditaruh paling atas (dianggap
  paling mendesak). Ubah urutan ini di `buildPriorityList()` kalau dosen
  menilai sebaliknya.

Contoh uji di soal sudah dicocokkan secara manual terhadap rumus ini (bobot
4/2 hari → 2,00; bobot 3/hari ini → 3,00; terlambat selalu di atas).

## Catatan

- Menghapus mata kuliah akan ikut menghapus semua tugas di dalamnya
  (cascade) — ini asumsi saya karena soal tidak menyebutkan perilaku ini.
- Drag & drop (bonus) pakai `LongPressDraggable` + `DragTarget` bawaan
  Flutter, tanpa paket tambahan — tekan-tahan kartu lalu geser ke kolom lain.
