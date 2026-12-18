---
title: Pemberitahuan
description: Gunakan kontrol notifikasi dan jangan ganggu.
---

`argvus-notifications` menyediakan perintah notifikasi dan konfigurasi Dunst. Antarmuka publiknya meliputi:

```sh
argvus notifications status
argvus notifications dnd status
argvus notifications dnd on
argvus notifications dnd off
argvus notifications dnd toggle
argvus notifications corners RADIUS
```

`argvus notifications corners RADIUS` mengatur radius sudut kartu notifikasi, dalam piksel. Pengaturan tata letak menggunakannya untuk menerapkan radius; pengguna mengubahnya melalui Control Center.

Riwayat tetap terlihat saat Jangan Ganggu aktif. Notifikasi dikelompokkan per aplikasi, awalnya diciutkan dengan pratinjau terbaru. Buka grup lalu pilih judul untuk membaca teks lengkap. Hapus satu grup atau seluruh riwayat. Pembaruan mempertahankan grup terbuka. Pemuatan ulang tema tetap ditunda selama Jangan Ganggu.

Pop-up berupa kartu dengan lebar 280–380 px dan tinggi dinamis hingga 160 px; dua notifikasi dapat tampil bersama indikator kelebihan. Setiap kartu menampilkan ikon 48 px, nama aplikasi dengan warna aksen tema, judul tebal, dan teks pesan. Bilah progres muncul saat pengirim memberikan nilai. Pengirim yang tidak memberikan nama aplikasi (melaporkan "notify-send") tidak menampilkan baris nama. Notifikasi kritis menggunakan latar kritis tema dan batas yang lebih terlihat.

Sudut kartu mengikuti sudut jendela: persegi dalam mode Sticky, dan membulat dengan radius yang sama saat Rounded diaktifkan di pengaturan batas Control Center (Spaced mengaktifkannya secara default). Latar kartu tembus pandang saat efek transparansi diaktifkan, dan buram saat dinonaktifkan.

Kartu menampilkan ikon atau gambar yang dikirim aplikasi. Jika aplikasi yang dikenal (peramban, Discord, Spotify, Telegram, Slack, Steam, dan lainnya, yang ditentukan oleh aturan `[argvus-app-*]`) tidak mengirim ikon, ikon aplikasinya sendiri dipakai; pengirim lain mendapat ikon umum yang dipilih menurut urgensi. Notifikasi yang dikirim ARGVUS sendiri menampilkan nama ARGVUS dan ikon untuk subjeknya. Paket memasang tema ikon tersembunyi `argvus-notifications` agar ikon aplikasi yang dipaketkan tetap ditemukan meskipun Flatpak terpasang, dan paket ini bergantung pada `papirus-icon-theme`. Instalasi yang sudah ada menerima aturan ikon saat login atau muat ulang konfigurasi hanya jika `icon_theme` masih memakai nilai paket sebelumnya, atau saat tata letak kartu lama dimigrasikan; `icon_theme` yang sudah disesuaikan dipertahankan, dan aturan ikon juga tidak ditambahkan.

Untuk memberi ikon cadangan bagi aplikasi lain, tambahkan aturan ke `dunstrc` Anda sendiri di `$XDG_CONFIG_HOME/argvus/data/dunst/dunstrc`, seperti contoh di bawah. Dalam aturan Dunst, `icon` adalah kondisi pencocokan, bukan ikon yang ditampilkan; `default_icon` yang menentukan ikonnya.

```ini
[my-app]
    appname = "My App*"
    default_icon = my-app
```

Instalasi yang sudah ada: nilai di `dunstrc` pengguna yang masih sama dengan default paket sebelumnya diperbarui ke kartu baru saat login atau saat konfigurasi dimuat ulang; nilai yang sudah disesuaikan tetap dipertahankan. Jika pengguna menyesuaikan kunci global `format`, nilai ukuran dan jarak lama dibiarkan apa adanya. Kunci `corner_radius`, `icon_corner_radius`, dan `progress_bar_corner_radius` dikelola oleh ARGVUS.

```ini
dmenu = /usr/bin/argvus notification-action-picker
```
