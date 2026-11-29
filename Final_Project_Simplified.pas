Program SmartAudit;                       // Nathan Althaafa Rizq - 261401103
uses crt;

type
  data = record
    nama : string[30];
    tanggal, bulan, tahun : longint;
    saldo_awal, pemasukan, target_tabungan : longint;
    anggaran : array[1..4] of longint;
  end;

  transaksi = record
    hari, kategori, nominal, kunci : longint;
    keinginan : boolean;
  end;

var
  D : data;
  T : array[1..100] of transaksi;
  jumlah : longint;

Procedure Garis;
var
  k : integer;
begin
  for k := 1 to 30 do
    write('=');
  writeln;
end;

Function BacaAngka(pesan : string; minimal, maksimal : longint) : longint;
var
  teks : string;
  angka : longint;
  kode : integer;
  valid : boolean;
begin
  repeat
    write(pesan);
    readln(teks);
    val(teks, angka, kode);
    valid := (kode = 0) and (angka >= minimal) and (angka <= maksimal);
    if not valid then
      writeln('Input tidak valid. Isi angka ', minimal, ' sampai ', maksimal, '.');
  until valid;
  BacaAngka := angka;
end;

Function BacaBoolean(pesan : string) : boolean;
var
  i : string;
begin
  repeat
    write(pesan, ' (y/t): ');
    readln(i);
  until (i = 'y') or (i = 'Y') or (i = 't') or (i = 'T');
  BacaBoolean := (i = 'y') or (i = 'Y');
end;

Function NamaKategori(i : longint) : string;
begin
  case i of
    1 : NamaKategori := 'Makan';
    2 : NamaKategori := 'Transportasi';
    3 : NamaKategori := 'Pendidikan';
    4 : NamaKategori := 'Lainnya';
  end;
end;

// ---------- Perhitungan ----------

Function TotalKeluar : longint;
var
  i, total : longint;
begin
  total := 0;
  for i := 1 to jumlah do
    total := total + T[i].nominal;
  TotalKeluar := total;
end;

Function TotalKategori(k : longint) : longint;
var
  i, total : longint;
begin
  total := 0;
  for i := 1 to jumlah do
    if T[i].kategori = k then
      total := total + T[i].nominal;
  TotalKategori := total;
end;

Function SaldoAkhir : longint;
begin
  SaldoAkhir := D.saldo_awal + D.pemasukan - TotalKeluar;
end;

Function Melebihi(k : longint) : boolean;     
begin
  Melebihi := (D.anggaran[k] > 0) and (TotalKategori(k) > D.anggaran[k]);
end;

Function BuatKunci(prev, hari, kategori, nominal : longint) : longint;   // Maria Cinta Murni Zai - 261401090
begin
  BuatKunci := (prev * 7 + hari * 19 + kategori * 13 + nominal) mod 1000000;
end;

// ---------- 1. Setup awal ----------

Procedure SetupAwal;
begin
  clrscr;
  Garis;
  writeln('Setup Awal SmartAudit');
  Garis;
  with D do
  begin
    repeat
      write('Nama            : ');
      readln(nama);
    until length(nama) > 0;
    tanggal    := BacaAngka('Tanggal mulai   : ', 1, 31);
    bulan      := BacaAngka('Bulan mulai     : ', 1, 12);
    tahun      := BacaAngka('Tahun mulai     : ', 2000, 2100);
    saldo_awal := BacaAngka('Saldo awal (Rp) : ', 0, 1000000000);
  end;
end;

// ---------- 2. Pemasukan dan rencana ----------

Procedure PemasukanDanRencana;                 // Tessa Monica Tinambunan - 261401079
var
  i : integer;
  totalAnggaran : longint;
begin
  clrscr;
  Garis;
  writeln('Pemasukan dan Rencana');
  Garis;

  with D do
  begin
    pemasukan := BacaAngka('Total pemasukan (Rp) : ', 0, 1000000000);

    writeln;
    writeln('--- Anggaran Per Kategori ---');
    totalAnggaran := 0;
    for i := 1 to 4 do
    begin
      anggaran[i] := BacaAngka('Anggaran ' + NamaKategori(i) + ' : ', 0, pemasukan - totalAnggaran);
      totalAnggaran := totalAnggaran + anggaran[i];
    end;

    writeln;
    target_tabungan := BacaAngka('Target tabungan (Rp) : ', 0, 1000000000);
  end;

  writeln;
  Garis;
  writeln('Pemasukan dan rencana berhasil disimpan.');
  Garis;
end;

// ---------- 3. Catat transaksi harian ----------

Procedure CatatTransaksi;
var
  k : integer;
begin
  jumlah := jumlah + 1;
  Garis;
  writeln('Catat Transaksi ke-', jumlah);
  Garis;

  with T[jumlah] do
  begin
    hari := BacaAngka('Hari ke (1-30)    : ', 1, 30);

    writeln;
    for k := 1 to 4 do
      writeln(k, '. ', NamaKategori(k));
    kategori  := BacaAngka('Pilih kategori    : ', 1, 4);
    nominal   := BacaAngka('Nominal (Rp)      : ', 1, 10000000);
    keinginan := BacaBoolean('Termasuk keinginan? (t = kebutuhan)');
  end;
  writeln;
end;

// ---------- 4. Kunci dan peringatan ----------

Procedure KunciDanPeringatan;
var
  prev : longint;
begin
  if jumlah = 1 then
    prev := 0
  else
    prev := T[jumlah - 1].kunci;

  with T[jumlah] do
  begin
    kunci := BuatKunci(prev, hari, kategori, nominal);
    writeln('>> Kunci transaksi ke-', jumlah, ' : ', kunci);
    if Melebihi(kategori) then
      writeln('>> PERINGATAN: Pengeluaran melebihi anggaran ', NamaKategori(kategori), '!');
  end;
  if SaldoAkhir < 0 then
    writeln('>> PERINGATAN: Total pengeluaran melebihi saldo awal + pemasukan!');
end;

// ---------- 5. Loop 30 hari ----------

Procedure LoopPeriode30Hari;                   // Maria Cinta Murni Zai - 261401090
var
  selesai : boolean;
begin
  repeat
    CatatTransaksi;
    KunciDanPeringatan;

    if T[jumlah].hari = 30 then
    begin
      writeln('>> Status 30 hari : SUDAH SELESAI.');
      selesai := true;
    end
    else
    begin
      writeln('>> Status 30 hari : BELUM SELESAI, lanjut ke pencatatan berikutnya.');
      selesai := (jumlah >= 100) or not BacaBoolean('Lanjut catat transaksi lagi');
    end;
  until selesai;
end;

// ---------- 6. Audit dan rekonsiliasi ----------

Procedure AuditDanRekonsiliasi;
var
  i, prev : longint;
  syarat1, syarat2, syarat3 : boolean;
begin
  syarat1 := true;
  prev := 0;
  for i := 1 to jumlah do
  begin
    if T[i].kunci <> BuatKunci(prev, T[i].hari, T[i].kategori, T[i].nominal) then
      syarat1 := false;
    prev := T[i].kunci;
  end;

  syarat2 := true;
  for i := 1 to 4 do
    if Melebihi(i) then
      syarat2 := false;

  syarat3 := SaldoAkhir >= 0;

  Garis;
  writeln('Audit dan Rekonsiliasi (3 Syarat)');
  Garis;
  writeln('Syarat 1 (Rantai kunci valid) : ', syarat1);
  writeln('Syarat 2 (Anggaran aman)      : ', syarat2);
  writeln('Syarat 3 (Saldo akhir >= 0)   : ', syarat3, ' (Saldo: Rp ', SaldoAkhir, ')');
  if syarat1 and syarat2 and syarat3 then
    writeln('Hasil Audit: SEMUA 3 SYARAT TERPENUHI.')
  else
    writeln('Hasil Audit: BELUM SEMUA SYARAT TERPENUHI.');
  Garis;
end;

// ---------- 7. Analisis dan laporan ----------

Procedure AnalisisDanLaporan;                  // William Winston - 261401036
var
  i, terbesar, totalKebutuhan, totalKeinginan : longint;
begin
  totalKebutuhan := 0;
  totalKeinginan := 0;
  for i := 1 to jumlah do
    if T[i].keinginan then
      totalKeinginan := totalKeinginan + T[i].nominal
    else
      totalKebutuhan := totalKebutuhan + T[i].nominal;

  terbesar := 1;
  for i := 2 to 4 do
    if TotalKategori(i) > TotalKategori(terbesar) then
      terbesar := i;

  Garis;
  writeln('Analisis dan Laporan Keuangan');
  Garis;
  writeln('Pengeluaran per kategori:');
  for i := 1 to 4 do
  begin
    write(i, '. ', NamaKategori(i), ' : Rp ', TotalKategori(i), ' (anggaran Rp ', D.anggaran[i], ') ');
    if Melebihi(i) then
      writeln('[MELEBIHI]')
    else
      writeln('[AMAN]');
  end;
  Garis;
  writeln('Total pengeluaran : Rp ', TotalKeluar);
  writeln('Kebutuhan         : Rp ', totalKebutuhan);
  writeln('Keinginan         : Rp ', totalKeinginan);
  if TotalKeluar > 0 then
    writeln('Porsi keinginan   : ', totalKeinginan / TotalKeluar * 100 : 0 : 1, '%');
  writeln('Kategori terbesar : ', NamaKategori(terbesar));
  Garis;
  writeln('Saldo akhir       : Rp ', SaldoAkhir);
  writeln('Target tabungan   : Rp ', D.target_tabungan);
  if SaldoAkhir >= D.target_tabungan then
    writeln('Target tabungan TERCAPAI.')
  else
    writeln('Target tabungan BELUM tercapai, kurang Rp ', D.target_tabungan - SaldoAkhir);
  Garis;
end;

begin
  jumlah := 0;
  SetupAwal;
  PemasukanDanRencana;

  clrscr;
  LoopPeriode30Hari;

  writeln;
  AuditDanRekonsiliasi;
  AnalisisDanLaporan;

  writeln('Tekan Enter untuk keluar...');
  readln;
end.
