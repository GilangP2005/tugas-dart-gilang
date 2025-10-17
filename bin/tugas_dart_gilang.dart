// Fungsi untuk menentukan predikat berdasarkan nilai
String tentukanPredikat(int nilai) {
  String predikat;
  if (nilai >= 85) {
    predikat = 'A (Sangat Baik)';
  } else if (nilai >= 75) {
    predikat = 'B (Baik)';
  } else if (nilai >= 65) {
    predikat = 'C (Cukup)';
  } else {
    predikat = 'D (Kurang)';
  }
  return predikat;
}

void main() {
  // Daftar siswa yang berisi Map (nama dan nilai)
  List<Map<String, dynamic>> daftarSiswa = [
    {'nama': 'Budi', 'nilai': 85},
    {'nama': 'Ani', 'nilai': 72},
    {'nama': 'Candra', 'nilai': 60},
    {'nama': 'Dewi', 'nilai': 95},
  ];

  print('--- Laporan Nilai Siswa ---');

  // Loop untuk memproses setiap siswa dalam daftar
  for (var siswa in daftarSiswa) {
    String nama = siswa['nama'];
    int nilai = siswa['nilai'];
    String predikat = tentukanPredikat(nilai);

    print('Nama: $nama, Nilai: $nilai, Predikat: $predikat');
  }
}