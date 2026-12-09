# Info Gempa

**Aysar Afdhillah Akbar — D121241015**

Info Gempa adalah aplikasi Flutter satu halaman yang menampilkan informasi gempa bumi terkini di Indonesia. Datanya diambil langsung dari **API Data Terbuka BMKG**, yang gratis dan tidak memerlukan API key. Tidak ada data yang ditulis manual di dalam kode.

## Yang ditampilkan
- **Gempa terbaru:** magnitudo (warnanya berubah sesuai kekuatan gempa), lokasi, tanggal dan jam, sudah berapa lama terjadi, serta status potensi tsunami.
- **Detail:** kedalaman beserta jenisnya (dangkal, menengah, atau dalam), koordinat, dan daerah yang merasakan guncangan.
- **Peta guncangan** (shakemap) dari BMKG.
- **Daftar 15 gempa terakhir dengan magnitudo 5.0 ke atas.**

## Cara kerja
Kode dibagi ke tiga folder. `services` berisi satu-satunya file yang mengambil data dari internet. `models` mengubah data JSON menjadi objek Dart lewat `fromJson`. `ui` menampilkan data tersebut: `screens` mengatur state, sedangkan `widgets` hanya menerima data lewat constructor.

Aplikasi menangani tiga kondisi:
- **Loading:** muncul indikator memuat.
- **Sukses:** data ditampilkan dan bisa diperbarui dengan menarik layar ke bawah atau menekan tombol ⟳.
- **Error:** muncul pesan sesuai penyebabnya (tidak ada internet, server lambat, atau server bermasalah) dan tombol **Coba Lagi**.

Aplikasi lolos `flutter analyze` tanpa masalah.
