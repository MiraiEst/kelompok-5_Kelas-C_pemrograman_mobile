int hitungBiayaPemakaian(int kwh) {
  int biaya = 0;
  int sisa = kwh;

  if (sisa > 100) {
    biaya += (sisa - 100) * 1700;
    sisa = 100;
  }
  if (sisa > 50) {
    biaya += (sisa - 50) * 1450;
    sisa = 50;
  }
  biaya += sisa * 1200;

  return biaya;
}

int tentukanBiayaBeban(int dayaVA) {
  if (dayaVA >= 2200) {
    return 40000;
  } else if (dayaVA >= 1300) {
    return 25000;
  } else {
    return 15000;
  }
}

int hitungPajak(int total) {
  return (total * 0.03).round();
}

void main() {
  List<Map<String, dynamic>> daftarPelanggan = [
    {'nama': 'Rumah Pak Budi', 'daya': 900, 'kwh': 45},
    {'nama': 'Rumah Bu Sari', 'daya': 1300, 'kwh': 120},
    {'nama': 'Kos Melati', 'daya': 2200, 'kwh': 310},
    {'nama': 'Warung Andi', 'daya': 1300, 'kwh': 85},
  ];

  int totalSemua = 0;

  for (int i = 0; i < daftarPelanggan.length; i++) {
    var pelanggan = daftarPelanggan[i];
    String nama = pelanggan['nama'] as String;
    int daya = pelanggan['daya'] as int;
    int kwh = pelanggan['kwh'] as int;

    int biayaPemakaian = hitungBiayaPemakaian(kwh);
    int biayaBeban = tentukanBiayaBeban(daya);
    int pajak = hitungPajak(biayaPemakaian + biayaBeban);
    int totalTagihan = biayaPemakaian + biayaBeban + pajak;
    totalSemua += totalTagihan;

    print('${i + 1}. $nama ($daya VA)');
    print('   Pemakaian      : $kwh kWh');
    print('   Biaya Pemakaian: Rp$biayaPemakaian');
    print('   Biaya Beban    : Rp$biayaBeban');
    print('   Pajak (3%)     : Rp$pajak');
    print('   Total Tagihan  : Rp$totalTagihan');
    print('----------------------------------------------------');
  }

  print('TOTAL TAGIHAN SEMUA PELANGGAN : Rp$totalSemua');
  print('====================================================');
}
