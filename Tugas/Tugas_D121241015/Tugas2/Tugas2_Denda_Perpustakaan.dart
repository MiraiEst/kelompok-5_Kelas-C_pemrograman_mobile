int hitungHariTerlambat(int lamaPinjam, int batasHari) {
  if (lamaPinjam > batasHari) {
    return lamaPinjam - batasHari;
  }
  return 0;
}

int hitungDenda(int hariTerlambat, String jenisBuku) {
  int dendaPerHari;
  if (jenisBuku == 'Referensi') {
    dendaPerHari = 5000;
  } else if (jenisBuku == 'Novel') {
    dendaPerHari = 2000;
  } else {
    dendaPerHari = 1000;
  }

  int denda = hariTerlambat * dendaPerHari;
  if (denda > 50000) {
    denda = 50000;
  }
  return denda;
}

String tentukanStatus(int hariTerlambat) {
  if (hariTerlambat == 0) {
    return 'Tepat Waktu';
  } else if (hariTerlambat <= 7) {
    return 'Terlambat';
  } else {
    return 'Terlambat Berat (diblokir sementara)';
  }
}

void main() {
  const int batasHari = 7;

  List<Map<String, dynamic>> daftarPeminjaman = [
    {'peminjam': 'Rina', 'judul': 'Algoritma Dasar', 'jenis': 'Referensi', 'lama': 10},
    {'peminjam': 'Fajar', 'judul': 'Laskar Pelangi', 'jenis': 'Novel', 'lama': 5},
    {'peminjam': 'Dewi', 'judul': 'Majalah Sains', 'jenis': 'Majalah', 'lama': 12},
    {'peminjam': 'Bayu', 'judul': 'Kalkulus Lanjut', 'jenis': 'Referensi', 'lama': 25},
  ];

  int totalDenda = 0;

  for (var pinjam in daftarPeminjaman) {
    String peminjam = pinjam['peminjam'] as String;
    String judul = pinjam['judul'] as String;
    String jenis = pinjam['jenis'] as String;
    int lama = pinjam['lama'] as int;

    int hariTerlambat = hitungHariTerlambat(lama, batasHari);
    int denda = hitungDenda(hariTerlambat, jenis);
    String status = tentukanStatus(hariTerlambat);
    totalDenda += denda;

    print('Peminjam       : $peminjam');
    print('Judul Buku     : $judul ($jenis)');
    print('Lama Pinjam    : $lama hari');
    print('Hari Terlambat : $hariTerlambat hari');
    print('Denda          : Rp$denda');
    print('Status         : $status');
    print('---------------------------------------------------------------');
  }

  print('TOTAL DENDA TERKUMPUL : Rp$totalDenda');
}
