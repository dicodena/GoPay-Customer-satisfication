# GoPay-Customer-satisfication
Menjelaskan dan memprediksi faktor faktor yang mempengaruhi kepuasan pengguna GoPay dengan menggunakan regresi linear

## Deskripsi
Proyek ini bertujuan untuk menganalisis faktor-faktor yang mempengaruhi tingkat kepuasan pengguna dompet digital GoPay dengan menggunakan pendekatan model regresi linear berganda. Dataset diperoleh dari 118 responden dari kuesioner yang disebar kepada pengguna gopay

## Tujuan
* Mengetahui faktor terbesar yang memengaruhi kepuasan pengguna
* Memilih model regresi terbaik dan paling stabil untuk memprediksi kepuasan pengguna

## Tech Stack
* **Python** : Untuk data cleaning dan eksplorasi data (EDA)
* **R** : untuk membuat model statistik

## Variabel yang dianalisis
* **Variabel respon (Y)**: Kepuasan pengguna
* **Variabel Prediktor Kontinu** : Kemudahan Penggunaan, Keamanan Transaksi, Kemanfaatan, Kualitas Layanan, dan Kecepatan Aplikasi
* **Variabel Prediktor Kategorik** :Jenis kelamin dan kelompok usia

## Metodologi
* **Membangun Model awal**: Membangun model yang kompleks dengan pengaruh kuadratik dan interaksi
* **Seleksi Model** : Menggunakan kombinasi uji Stepwise Regression, Best Subset Regression, dan Uji bersarang ANOVA untuk menemukan model yang parsimoni
* **Diagnosis Model** : Uji normalitas, uji homoskedastisitas, dan uji independensi
* **Perbaikan Model** : Menerapkan Transformasi Box-cox karena ada masalah heteroskedastisitas pada model awal
* **Validasi Model** : Menggunakan metode K-Fold Cross Validation untiuk mengukur kemampuan generalisasi model melalui metrik RMSE, MAE, dan R-Squared

##  Hasil dan Kesimpulan Utama
* **Model Final:** Model sederhana yang tertransformasi Box-Cox terpilih sebagai model terbaik dengan persamaan:
  $$Y = -110.177 + 14.496X_2 + 9.596X_3 + 6.021X_4 + 15.875X_5$$
* **Performa Prediksi:** Model ini mampu menjelaskan **61,63%** keragaman data ($R^2$ pada data uji) dengan tingkat kesalahan (RMSE) sebesar 15.91005 dan MAE sebesar 12.71725.
* **Faktor Utama:** Faktor yang paling berpengaruh secara signifikan terhadap kepuasan pengguna adalah **Kecepatan Aplikasi (X5)** (memberikan dampak peningkatan terbesar).
* **Faktor Terlemah:** Faktor **Kualitas Layanan (X4)** merupakan prediktor yang paling lemah, namun tetap dipertahankan karena secara statistik berkontribusi menjaga nilai *Adjusted R-Squared*.

##  Rekomendasi Bisnis untuk GoPay

Berdasarkan hasil analisis, berikut adalah rekomendasi strategis berbasis data untuk manajemen/tim pengembang GoPay:

1. **Prioritaskan Optimasi Kecepatan Aplikasi (Infrastruktur IT)**
   Karena "Kecepatan Aplikasi" adalah pendorong utama kepuasan, alokasi sumber daya harus difokuskan untuk memastikan transisi antar menu bebas *lagging*, pemindaian QRIS yang instan, dan proses konfirmasi PIN dalam hitungan detik.
2. **Evaluasi & Perombakan Kualitas Layanan (*Customer Service*)**
   Sebagai faktor terlemah, standar pelayanan *Customer Service* perlu ditingkatkan. *Service Level Agreement* (SLA) untuk merespons keluhan (misal: saldo terpotong tapi transaksi gagal) harus dipercepat dan dijamin keakuratannya.
3. **Pertahankan Standar Keamanan Transaksi**
   Gopay harus konsisten berinvestasi pada sistem keamanan siber, menjamin akurasi riwayat transaksi, dan menjaga keandalan sistem *login* biometrik/PIN.
4. **Optimalisasi Fitur Kemanfaatan (Promo & Ekosistem)**
   Pertahankan program loyalitas (promo/diskon) dan perluasan ketersediaan QRIS. Layanan transfer antar bank juga menjadi nilai tambah yang secara nyata dirasakan manfaatnya (menghemat pengeluaran pengguna).
