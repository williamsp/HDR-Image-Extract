# HDR Image Extract

[English](README.md) | _Bahasa Indonesia_

HDR Image Extract adalah sebuah skrip batch untuk Windows yang memungkinkan Anda mengekstrak gain map dari sebuah berkas citra HDR dan menambahkannya kembali ke dalam berkas citra SDR untuk memulihkan informasi HDR yang hilang pada berkas hasil penyuntingan foto.

## Latar belakang

Fitur _High Dynamic Range_ (HDR) pada kamera akan menangkap rentang kecemerlangan cahaya yang lebih luas dibandingkan pengambilan foto biasa atau _Standard Dynamic Range_ (SDR). Tergantung perangkatnya, dalam berkas foto akhir, rincian informasi yang disebut _gain map_ ini dapat disimpan sebagai sisipan yang dikenal dengan nama _metadata_, atau dapat juga sebagai akhiran yang dikenal dengan nama _trailer_.

Dengan sistem dan layar yang mendukung fitur _Extreme Dynamic Range_ (XDR) atau setidaknya HDR, tingkat kecerahan tampilan bisa diatur hingga piksel per piksel, jadi tidak diterapkan serentak ke seluruh bagian layar. Saat menampilkan foto dengan informasi HDR, bagian terang dari gambar akan tampak lebih cerah, dan bagian gelapnya akan terlihat lebih dalam tanpa kehilangan detail, menghasilkan warna yang terlihat lebih kaya dan pemandangan yang terasa lebih realistis.

Semua terlihat sempurna sampai Anda perlu menyunting foto tersebut. Saya pun sempat mencoba beberapa perangkat lunak "photo editing" di luar sana, sayangnya tidak ada yang pas. GIMP dan IrfanView mengabaikan informasi HDR sama sekali. Photopea bisa menemukan informasi HDR, tapi ditampilkan sebagai lapisan citra yang bersifat hanya-baca. Setelah melakukan penyuntingan, informasi HDR tersebut akan hilang baik karena tidak dikenali atau karena tidak mampu ditulis ulang ke dalam berkas hasil ekspor oleh program-program tersebut.

Oleh karena itulah, skrip ini saya ciptakan. Ini menyederhanakan proses kerja dengan berkas HDR, membuatnya lebih mudah diakses untuk diedit dan dilihat. Gain map dari metadata akan diekstrak dan akan ditambahkan kembali sebagai trailer.

## Cara menggunakan

### Untuk keseluruhan direktori

1. Unduh rilis terbaru.
2. Ekstrak berkas program di direktori yang sama dengan citra HDR .jpg Anda.
3. Jalankan "extract_gainmap_dir.bat", dan gain map akan diekstrakkan dari citra HDR Anda sebagai "_filename_\_gainmap.jpg".
4. Sunting citra HDR Anda menggunakan perangkat lunak penyuntingan foto sesuai kebutuhan yang akan mengonversinya menjadi citra SDR.
5. Jalankan "add_gainmap_dir.bat", dan gain map akan ditambahkan ke citra SDR Anda sebagai "_filename_\_hdr.jpg".
6. Jika dibutuhkan, jalankan "get_gainmap_dir.bat", dan gain map akan diambilkan kembali dari citra HDR hasil proses sebelumnya sebagai "_filename_\_gainmaptrail.jpg".

### Untuk berkas tunggal

1. Unduh rilis terbaru.
2. Ekstrak berkas program ke lokasi yang Anda inginkan.
3. Daftarkan lokasi instalasi sebagai PATH pada variabel lingkungan sistem.
    1. Pada Menu Mulai Windows, cari "Edit the system environment variables" (atau "Edit variabel lingkungan sistem" pada Windows bahasa Indonesia).
    2. Pergi ke tab "Advanced" dan klik "Environment Variables".
    3. Di bagian "System variables", cari variabel bernama "Path", pilih baris tersebut, dan klik "Edit".
    4. Klik "New" dan tempelkan jalur direktori instalasi Anda.
    5. Klik "OK" di semua jendela untuk menerapkan perubahan.
4. Seret dan lepas citra HDR Anda ke berkas "extract_gainmap_dragndrop.bat" di Windows File Explorer, dan gain map akan diekstrakkan sebagai "_filename_\_gainmap.jpg".
4. Sunting citra HDR Anda menggunakan perangkat lunak penyuntingan foto sesuai kebutuhan yang akan mengonversinya menjadi citra SDR.
6. Seret dan lepas citra SDR Anda ke berkas "add_gainmap_dragndrop.bat" di Windows File Explorer, dan gain map akan ditambahkan sebagai "_filename_\_hdr.jpg".
7. Jika dibutuhkan, seret dan lepas citra HDR hasil proses sebelumnya ke berkas "get_gainmap_dragndrop.bat", dan gain map akan diambilkan kembali sebagai "_filename_\_gainmaptrail.jpg".

Catatan: Selain menggunakan seret dan lepas, Anda juga dapat klik kanan pada citra HDR Anda, pilih "Open with" (atau "Buka dengan" pada Windows bahasa Indonesia), lalu pilih "extract_gainmap_dragndrop.bat" dan "add_gainmap_dragndrop.bat" di "Other applications" (atau "Aplikasi lain" pada Windows bahasa Indonesia).

## Kredit

* [ExifTool oleh Phil Harvey](https://exiftool.org) - digunakan untuk membaca gain map
* [Bromo-Tengger-Semeru National Park sunrise oleh Akmaie Ajam](https://commons.wikimedia.org/wiki/File:Bromo-Tengger-Semeru_National_Park_sunrise.jpg) - digunakan untuk foto contoh
