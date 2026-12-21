# Taskara — Papan Tugas Kuliah
\
Taskara adalah aplikasi mobile sederhana yang dirancang untuk membantu mahasiswa mengatur dan memantau tugas kuliah agar lebih terorganisir. Aplikasi ini menggunakan konsep Kanban Board, sehingga pengguna dapat melihat tugas berdasarkan progres pengerjaannya, mulai dari belum dikerjakan, sedang dikerjakan, hingga selesai.\
\
Tidak hanya sebagai tempat mencatat tugas, Taskara juga memiliki fitur prioritas otomatis yang membantu mahasiswa menentukan tugas mana yang sebaiknya dikerjakan terlebih dahulu berdasarkan bobot dan deadline.\
\
Dengan penyimpanan lokal menggunakan SQLite, seluruh data mata kuliah dan tugas tetap tersimpan meskipun aplikasi ditutup.\
\
\---\
\
\## ✨ Fitur Utama\
\
\### 1. Manajemen Mata Kuliah\
Pengguna dapat menambahkan, melihat, mengubah, dan menghapus data mata kuliah. Data ini nantinya digunakan untuk mengelompokkan tugas sesuai mata kuliah masing-masing.\
\
\### 2. Manajemen Tugas\
Setiap tugas memiliki beberapa informasi yang dapat diisi oleh pengguna, yaitu:\
\- Judul tugas.\
\- Mata kuliah.\
\- Deadline atau batas pengumpulan.\
\- Bobot tugas (1–5).\
\- Deskripsi tambahan.\
\
Pengguna juga dapat mengubah maupun menghapus tugas yang sudah dibuat.\
\
\### 3. Kanban Board\
Taskara memiliki papan tugas dengan tiga kolom utama:\
\
\- Belum: Tugas yang belum mulai dikerjakan.\
\- Dikerjakan: Tugas yang sedang dalam proses pengerjaan.\
\- Selesai: Tugas yang sudah berhasil diselesaikan.\
\
Pengguna dapat memindahkan tugas dari satu kolom ke kolom lainnya sesuai perkembangan pengerjaan.\
\
\### 4. Prioritas Tugas Otomatis\
Taskara dapat mengurutkan tugas yang belum selesai berdasarkan tingkat kepentingan dan kedekatan deadline.\
\
Tugas yang sudah melewati deadline akan mendapatkan status \*\*Terlambat\*\* dan selalu ditempatkan di urutan paling atas.\
\
\### 5. Filter Berdasarkan Mata Kuliah\
Pengguna dapat memfilter daftar tugas berdasarkan mata kuliah tertentu agar lebih mudah menemukan dan memantau tugas yang sedang dikerjakan.\
\
\### 6. Drag and Drop (Bonus)\
Untuk mempermudah pengelolaan tugas, Taskara menyediakan fitur drag and drop. Pengguna cukup menekan dan menahan kartu tugas, kemudian menggesernya ke kolom lain untuk mengubah status pengerjaannya.\
\
\---\
\
\## 📊 Sistem Perhitungan Prioritas\
\
Salah satu fitur yang menjadi keunggulan Taskara adalah perhitungan prioritas tugas secara otomatis.\
\
Perhitungan menggunakan rumus:\
\
Skor Prioritas = Bobot Tugas / Sisa Hari Menuju Deadline
\
Hasil perhitungan ditampilkan dengan dua angka di belakang koma.\
\
\### Aturan Perhitungan\
\
\- Bobot tugas menggunakan skala 1 sampai 5.\
\- Deadline hari ini dihitung memiliki sisa waktu 1 hari.\
\- Tugas yang sudah melewati deadline dan belum selesai mendapatkan status Terlambat.\
\- Tugas Terlambat selalu berada di urutan paling atas, berapa pun skor tugas lainnya.\
\- Jika skor prioritas sama, tugas dengan deadline lebih dekat akan ditampilkan lebih dahulu.\
\- Tugas yang sudah berada di kolom Selesai tidak akan muncul dalam daftar prioritas.\
\
\### Contoh Perhitungan\
\
\| Kondisi Tugas | Perhitungan | Skor |\
\|---|---|---|\
\| Bobot 4, deadline 2 hari lagi | 4 / 2 | 2,00 |\
\| Bobot 3, deadline hari ini | 3 / 1 | 3,00 |\
\| Bobot 1, deadline sudah lewat | Status Terlambat | Paling atas |\
\
Catatan: Jika terdapat beberapa tugas yang sama-sama Terlambat, Taskara menggunakan asumsi bahwa tugas dengan deadline paling lama terlewati akan ditampilkan lebih dahulu.\
\
\---\
\
\## 🔄 Alur Penggunaan Aplikasi\
\
Secara umum, penggunaan Taskara cukup sederhana. Berikut alur yang dapat diikuti:\
\
1\. Tambahkan Mata Kuliah
&#x20;  Masukkan daftar mata kuliah yang sedang diikuti agar tugas dapat dikelompokkan dengan baik.\
\
2\. Buat Tugas Baru
&#x20;  Masukkan judul tugas, pilih mata kuliah, tentukan deadline, isi bobot tugas, dan tambahkan deskripsi jika diperlukan.\
\
3\. Kelola Tugas di Papan Kanban
&#x20;  Tugas yang baru dibuat akan masuk ke kolom Belum. Ketika mulai dikerjakan, pindahkan ke kolom Dikerjakan.\
\
4\. Pantau Daftar Prioritas
&#x20;  Buka halaman Prioritas untuk melihat tugas yang perlu diselesaikan terlebih dahulu berdasarkan perhitungan otomatis.\
\
5\. Selesaikan Tugas
&#x20;  Setelah tugas selesai, pindahkan ke kolom Selesai. Tugas tersebut tidak akan muncul lagi dalam daftar prioritas.\
\
6\. Gunakan Filter Mata Kuliah
&#x20;  Jika memiliki banyak tugas, gunakan filter untuk menampilkan tugas dari mata kuliah tertentu.\
\
\---\
\
\## 🧭 Navigasi Aplikasi\
\
Taskara memiliki tiga menu utama yang dapat diakses melalui navigasi aplikasi.\
\
\| Menu | Kegunaan |\
\|---|---|\
\| Papan | Melihat dan mengelola tugas melalui Kanban Board |\
\| Prioritas | Melihat daftar tugas berdasarkan urutan prioritas |\
\| Mata Kuliah | Menambahkan dan mengelola data mata kuliah |\
\
\---\
\
\## 🛠️ Teknologi yang Digunakan\
\
Berikut teknologi dan library yang digunakan dalam pengembangan Taskara:\
\
\| Teknologi | Kegunaan |\
\|---|---|\
\| Flutter | Framework untuk membangun aplikasi mobile |\
\| Dart | Bahasa pemrograman utama |\
\| SQLite | Penyimpanan data lokal |\
\| sqflite | Menghubungkan aplikasi dengan database SQLite |\
\| Provider | Mengelola state aplikasi |\
\| LongPressDraggable | Membuat fitur drag and drop |\
\| DragTarget | Menentukan kolom tujuan pemindahan tugas |\
\
\### Mengapa Menggunakan SQLite?\
\
Taskara menggunakan SQLite agar pengguna dapat mengelola tugas tanpa harus bergantung pada koneksi internet atau server eksternal.\
\
Data mata kuliah dan tugas disimpan langsung di perangkat, sehingga tetap tersedia ketika aplikasi ditutup dan dibuka kembali.\
\
\---\
\
\## 📁 Struktur Folder\
\
Berikut gambaran struktur folder utama project Taskara:\
\
\`\`\`text\
lib/\
├── models/\
│   ├── course.dart\
│   ├── task.dart\
│   └── board_column.dart\
│\
├── services/\
│   ├── database_service.dart\
│   └── priority_calculator.dart\
│\
├── providers/\
│   └── app_state.dart\
│\
├── screens/\
│   ├── home_screen.dart\
│   ├── board_screen.dart\
│   ├── priority_screen.dart\
│   └── courses_screen.dart\
│\
├── widgets/\
│   ├── task_card.dart\
│   ├── task_form_dialog.dart\
│   └── course_form_dialog.dart\
│\
└── main.dart\
\`\`\`\
\
Penjelasan singkat:
\
\- \`models/\` – Menyimpan struktur data mata kuliah, tugas, dan status Kanban.\
\- \`services/\` – Mengatur database SQLite dan perhitungan prioritas.\
\- \`providers/\` – Mengelola state dan komunikasi antara tampilan dengan database.\
\- \`screens/\` – Berisi halaman utama aplikasi.\
\- \`widgets/\` – Berisi komponen tampilan yang dapat digunakan kembali.\
\
\---\
\
\## 🚀 Cara Menjalankan Project\
\
Untuk menjalankan Taskara di komputer, pastikan sudah menginstal Flutter SDK dan Android SDK.\
\
\### 1. Clone Repository\
\
\`\`\`bash\
git clone URL_REPOSITORY_KAMU\
\`\`\`\
\
Masuk ke folder project:\
\
\`\`\`bash\
cd nama-folder-project\
\`\`\`\
\
\### 2. Buat Folder Platform\
\
Jika repository hanya menyediakan \`pubspec.yaml\` dan folder \`lib/\`, jalankan:\
\
\`\`\`bash\
flutter create .\
\`\`\`\
\
Perintah tersebut akan membuat folder platform seperti \`android/\` dan \`ios/\` menggunakan Flutter SDK.\
\
\### 3. Install Dependencies\
\
\`\`\`bash\
flutter pub get\
\`\`\`\
\
\### 4. Periksa Perangkat\
\
Pastikan emulator atau perangkat Android sudah terhubung:\
\
\`\`\`bash\
flutter devices\
\`\`\`\
\
\### 5. Jalankan Aplikasi\
\
\`\`\`bash\
flutter run\
\`\`\`\
\
Aplikasi Taskara akan mulai dijalankan pada perangkat yang dipilih.\
\
\---\
\
\## 📦 Dependencies\
\
Beberapa package utama yang digunakan dalam project ini:\
\
\`\`\`yaml\
dependencies:\
&#x20; flutter:\
&#x20;   sdk: flutter\
\
&#x20; sqflite: ^2.3.3\
&#x20; path: ^1.9.0\
&#x20; provider: ^6.1.2\
\`\`\`\
\
Untuk dependency lengkap, silakan lihat file \`pubspec.yaml\` pada repository.\
\
\---\
\
\## 🧪 Skenario Pengujian\
\
Beberapa hal yang dapat dicoba untuk memastikan fitur aplikasi berjalan sesuai ketentuan:\
\
\| No. | Pengujian | Hasil yang Diharapkan |\
\|---|---|---|\
\| 1 | Menambahkan mata kuliah | Data berhasil disimpan |\
\| 2 | Membuat tugas baru | Tugas muncul di kolom Belum |\
\| 3 | Mengubah status tugas | Tugas berpindah kolom |\
\| 4 | Menghitung bobot 4 dengan deadline 2 hari | Skor 2,00 |\
\| 5 | Menghitung bobot 3 dengan deadline hari ini | Skor 3,00 |\
\| 6 | Membuat tugas dengan deadline terlewati | Mendapat status Terlambat dan berada paling atas |\
\| 7 | Memindahkan tugas ke Selesai | Tidak muncul dalam daftar prioritas |\
\| 8 | Menggunakan filter mata kuliah | Tugas tampil sesuai mata kuliah |\
\| 9 | Menutup dan membuka aplikasi | Data sebelumnya tetap tersedia |\
\| 10 | Menggunakan drag and drop | Status tugas berhasil berubah |\
\
\---\
\
\## 📝 Catatan\
\
Beberapa hal yang perlu diketahui sebelum menggunakan Taskara:\
\
\- Aplikasi menggunakan database SQLite lokal.\
\- Data hanya tersimpan pada perangkat tempat aplikasi digunakan.\
\- Aplikasi belum menyediakan fitur login dan sinkronisasi antarperangkat.\
\- Penghapusan mata kuliah juga akan menghapus tugas yang berkaitan dengan mata kuliah tersebut.\
\- Daftar prioritas diperbarui berdasarkan status tugas dan tanggal deadline.\
\- Status Terlambat dihitung berdasarkan deadline dan tugas yang belum selesai.\
\
\---\
\
\## 🔮 Pengembangan Selanjutnya\
\
Taskara masih memiliki peluang untuk dikembangkan lebih lanjut. Beberapa fitur yang dapat ditambahkan pada versi berikutnya antara lain:\
\
\- Notifikasi pengingat deadline tugas.\
\- Tampilan kalender akademik.\
\- Statistik tugas yang sudah diselesaikan.\
\- Backup dan restore data.\
\- Sinkronisasi data menggunakan cloud.\
\- Dark Mode.\
\
Fitur-fitur tersebut merupakan ide pengembangan selanjutnya dan bukan bagian dari fitur wajib versi saat ini.\
\
\---\
\
\## 🎯 Tujuan Pengembangan\
\
Taskara dibuat sebagai project aplikasi mobile menggunakan Flutter untuk memenuhi kebutuhan Ujian Akhir Semester (UAS), sekaligus menjadi solusi sederhana bagi mahasiswa yang sering mengalami kesulitan dalam mengatur banyak tugas kuliah dengan deadline yang berbeda-beda.\
\
Melalui Taskara, pengelolaan tugas diharapkan menjadi lebih mudah, terarah, dan terorganisir.\
\
Taskara – Organize Your Tasks, Prioritize Your Future.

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
  
## Gambar Aplikasi Yang Telah Terinstall
<img width="612" height="1360" alt="image" src="https://github.com/user-attachments/assets/e157622b-a9e0-4c48-8ded-7c47ef140632" />
<img width="612" height="1360" alt="image" src="https://github.com/user-attachments/assets/1a16fb4b-e02a-44c8-a31d-4f1dc50775b0" />
<img width="1224" height="2720" alt="image" src="https://github.com/user-attachments/assets/a83f7594-72a4-4bdd-916c-bf47da957ae3" />
<img width="612" height="1360" alt="image" src="https://github.com/user-attachments/assets/f558127b-4469-420e-b1e5-fe002bb167b3" />
<img width="612" height="1360" alt="image" src="https://github.com/user-attachments/assets/3f73130a-0242-4e23-84a6-41b274c2fba2" />
