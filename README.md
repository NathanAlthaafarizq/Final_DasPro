<div align="center">

<img src="assets/banner.png" alt="SmartAudit: pencatat keuangan 30 hari dengan kunci berantai dan audit di akhir periode" width="100%">

![Bahasa](https://img.shields.io/badge/bahasa-Free%20Pascal-1f6feb?style=for-the-badge)
![Tipe](https://img.shields.io/badge/tipe-aplikasi%20terminal-0f5132?style=for-the-badge)
![Mata kuliah](https://img.shields.io/badge/mata%20kuliah-Dasar%20Pemrograman-7a2e14?style=for-the-badge)
![Kampus](https://img.shields.io/badge/USU-Ilmu%20Komputer-444444?style=for-the-badge)

[Dipakai untuk apa](#dipakai-untuk-apa) · [Alur program](#alur-program) · [Contoh sesi](#contoh-sesi) · [Cara menjalankan](#cara-menjalankan) · [Tim](#tim)

</div>

---

## Ringkasan

SmartAudit membantu kamu mengatur uang selama 30 hari. Kamu menuliskan saldo awal, pemasukan, anggaran tiap kategori, dan target tabungan. Setelah itu kamu mencatat pengeluaran hari demi hari. Program memberi peringatan ketika anggaran terlewati, memberi kunci pada setiap transaksi, mengaudit seluruh catatan di akhir periode, lalu menulis laporan.

Proyek ini menggabungkan tiga rancangan: **SMARTSAVE** (pengelolaan keuangan pribadi), **Auditra Kas** (kunci berantai dan peringatan transaksi aneh), dan **catatan harian sebulan**. Empat mahasiswa Ilmu Komputer, Universitas Sumatera Utara, menulisnya dalam Free Pascal sebagai proyek akhir mata kuliah Dasar Pemrograman.

## Dipakai untuk apa

Uang bulanan sering habis sebelum akhir bulan karena pengeluaran kecil tidak tercatat. SmartAudit meminta kamu membagi uang di awal, mencatat setiap pengeluaran, dan menunjukkan kategori mana yang melewati batas.

| Situasi | Cara memakai SmartAudit | Yang kamu dapat |
|---|---|---|
| **Anak kos dengan uang bulanan** | Isi uang bulanan sebagai pemasukan, bagi ke makan, transportasi, pendidikan, dan lainnya, lalu catat tiap pengeluaran. | Peringatan saat jatah makan terlewati di minggu ketiga, dan laporan kategori terbesar. |
| **Keluarga dengan uang belanja bulanan** | Isi uang belanja sebagai pemasukan, tandai pembelian yang termasuk keinginan, dan pasang target tabungan. | Porsi keinginan terhadap total pengeluaran, dan sisa uang di akhir bulan. |
| **Panitia acara atau kas kelas** | Isi dana kegiatan sebagai pemasukan dan catat pengeluaran panitia selama 30 hari. | Hasil audit tiga syarat yang bisa ditampilkan ke anggota saat laporan kegiatan. |

## Fitur

| Langkah | Prosedur | Fungsi |
|---|---|---|
| 1. Setup awal | `SetupAwal` | Menyimpan nama, tanggal mulai, dan saldo awal. |
| 2. Pemasukan dan rencana | `PemasukanDanRencana` | Menyimpan pemasukan, anggaran empat kategori, dan target tabungan. Anggaran tidak bisa melebihi pemasukan. |
| 3. Catat transaksi harian | `CatatTransaksi` | Menyimpan hari, kategori, nominal, dan prioritas (kebutuhan atau keinginan). |
| 4. Input valid? | `BacaAngka`, `BacaBoolean` | Menolak huruf dan angka di luar batas, lalu meminta input ulang. |
| 5. Kunci dan peringatan | `KunciDanPeringatan`, `BuatKunci` | Memberi kunci pada tiap transaksi dan memberi peringatan saat anggaran atau saldo terlewati. |
| 6. Loop 30 hari | `LoopPeriode30Hari` | Mengulang pencatatan sampai transaksi hari ke-30 tersimpan. |
| 7. Audit dan rekonsiliasi | `AuditDanRekonsiliasi` | Memeriksa tiga syarat: rantai kunci, anggaran, dan saldo akhir. |
| 8. Analisis dan laporan | `AnalisisDanLaporan` | Menampilkan pengeluaran per kategori, porsi keinginan, kategori terbesar, saldo akhir, dan status target tabungan. |

## Alur program

<div align="center">
  <img src="assets/alur-program.png" alt="Flowchart alur program SmartAudit" width="620">
</div>

## Cara kerja kunci berantai

Setiap transaksi menerima kunci yang dihitung dari datanya sendiri dan kunci transaksi sebelumnya:

```
kunci = (kunci_sebelumnya x 7 + hari x 19 + kategori x 13 + nominal) mod 1.000.000
```

```
transaksi 1:  kunci 1 = f(0,       data 1)
transaksi 2:  kunci 2 = f(kunci 1, data 2)
transaksi 3:  kunci 3 = f(kunci 2, data 3)
```

Saat audit, program menghitung ulang kunci setiap transaksi dan membandingkannya dengan kunci yang tersimpan. Kalau seseorang mengubah data satu transaksi tanpa menghitung ulang kuncinya, angka hasil hitung ulang berbeda dan syarat 1 gagal. Orang yang ingin memalsukan catatan harus menghitung ulang semua kunci sesudah transaksi itu.

Audit memeriksa tiga syarat:

1. Rantai kunci valid.
2. Tidak ada kategori yang melewati anggarannya.
3. Saldo akhir tidak negatif.

## Contoh sesi

Budi, mahasiswa perantau di Medan, memakai SmartAudit untuk bulan Desember. Tokoh dan angkanya fiktif.

| Isian | Nilai |
|---|---|
| Tanggal mulai | 1 / 12 / 2026 |
| Saldo awal | Rp 500.000 |
| Pemasukan (uang bulanan) | Rp 2.000.000 |
| Anggaran | Makan 900.000, Transportasi 300.000, Pendidikan 400.000, Lainnya 200.000 |
| Target tabungan | Rp 500.000 |

Budi mencatat lima transaksi:

| No | Hari | Kategori | Nominal | Prioritas | Kunci | Peringatan |
|---|---|---|---|---|---|---|
| 1 | 1 | Makan | 450.000 | Kebutuhan | 450032 | - |
| 2 | 3 | Transportasi | 150.000 | Kebutuhan | 300307 | - |
| 3 | 10 | Lainnya | 250.000 | Keinginan | 352391 | Anggaran Lainnya terlewati |
| 4 | 18 | Makan | 500.000 | Kebutuhan | 967092 | Anggaran Makan terlewati |
| 5 | 30 | Pendidikan | 300.000 | Kebutuhan | 70253 | - |

<details>
<summary><b>Lihat tampilan di terminal</b></summary>

**Mencatat transaksi ke-3**

```
==============================
Catat Transaksi ke-3
==============================
Hari ke (1-30)    : 10

1. Makan
2. Transportasi
3. Pendidikan
4. Lainnya
Pilih kategori    : 4
Nominal (Rp)      : 250000
Termasuk keinginan? (t = kebutuhan) (y/t): y

>> Kunci transaksi ke-3 : 352391
>> PERINGATAN: Pengeluaran melebihi anggaran Lainnya!
>> Status 30 hari : BELUM SELESAI, lanjut ke pencatatan berikutnya.
Lanjut catat transaksi lagi (y/t): y
```

**Audit setelah hari ke-30**

```
==============================
Audit dan Rekonsiliasi (3 Syarat)
==============================
Syarat 1 (Rantai kunci valid) : TRUE
Syarat 2 (Anggaran aman)      : FALSE
Syarat 3 (Saldo akhir >= 0)   : TRUE (Saldo: Rp 850000)
Hasil Audit: BELUM SEMUA SYARAT TERPENUHI.
==============================
```

**Laporan**

```
==============================
Analisis dan Laporan Keuangan
==============================
Pengeluaran per kategori:
1. Makan : Rp 950000 (anggaran Rp 900000) [MELEBIHI]
2. Transportasi : Rp 150000 (anggaran Rp 300000) [AMAN]
3. Pendidikan : Rp 300000 (anggaran Rp 400000) [AMAN]
4. Lainnya : Rp 250000 (anggaran Rp 200000) [MELEBIHI]
==============================
Total pengeluaran : Rp 1650000
Kebutuhan         : Rp 1400000
Keinginan         : Rp 250000
Porsi keinginan   : 15.2%
Kategori terbesar : Makan
==============================
Saldo akhir       : Rp 850000
Target tabungan   : Rp 500000
Target tabungan TERCAPAI.
==============================
```

</details>

Budi menutup bulan dengan sisa uang Rp 850.000 dan target tabungan tercapai. Audit menunjukkan dua kategori yang melewati anggaran, yaitu makan dan lainnya. Bulan depan ia bisa menaikkan jatah makan atau mengurangi pembelian keinginan.

## Cara menjalankan

Kamu membutuhkan [Free Pascal](https://www.freepascal.org/download.html) atau [Lazarus](https://www.lazarus-ide.org/).

```bash
fpc Final_Project.pas
./Final_Project          # Linux dan macOS
Final_Project.exe        # Windows
```

Ganti `Final_Project.pas` dengan nama file `.pas` di repositori ini kalau namanya berbeda.

### Batas input

| Isian | Batas |
|---|---|
| Tanggal, bulan, tahun mulai | 1 sampai 31, 1 sampai 12, 2000 sampai 2100 |
| Saldo awal, pemasukan, target tabungan | 0 sampai Rp 1.000.000.000 |
| Anggaran per kategori | 0 sampai sisa pemasukan yang belum dibagi |
| Hari transaksi | 1 sampai 30 |
| Nominal transaksi | Rp 1 sampai Rp 10.000.000 |
| Jumlah transaksi | maksimal 100 |

Kamu bisa berhenti sebelum hari ke-30 dengan menjawab `t` pada pertanyaan "Lanjut catat transaksi lagi". Program masuk ke audit dan laporan.

## Batasan

- Data tersimpan di memori selama program berjalan. Menutup program menghapus semua catatan.
- Rumus kunci sederhana dan ditulis untuk belajar. Rumus ini bukan enkripsi dan tidak cocok untuk data keuangan sungguhan.
- Satu periode memiliki satu pemasukan.
- Pengguna mengetik hari transaksi sendiri, jadi program tidak memaksa urutan hari naik.
- Tanggal mulai tidak diperiksa terhadap jumlah hari dalam bulan.

## Rencana pengembangan

- Menyimpan catatan ke file supaya audit bisa memeriksa data yang dibaca ulang.
- Menambah kategori, misalnya hiburan dan tagihan.
- Mendukung pemasukan lebih dari satu kali dalam satu periode.

## Tim

Proyek akhir mata kuliah Dasar Pemrograman, Program Studi Ilmu Komputer, Fakultas Ilmu Komputer dan Teknologi Informasi, Universitas Sumatera Utara.

| Anggota | NIM | Bagian |
|---|---|---|
| Nathan Althaafa Rizq | 261401103 | Setup awal, catat transaksi harian, alat bantu input |
| Tessa Monica Tinambunan | 261401079 | Pemasukan dan rencana |
| Maria Cinta Murni Zai | 261401090 | Kunci berantai, peringatan, loop 30 hari, audit dan rekonsiliasi |
| William Winston | 261401036 | Analisis dan laporan |
