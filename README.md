# Pink Shop - Latihan Responsi IF-D

Project Flutter aplikasi toko online sesuai latihan responsi IF-D.

## Identitas Project

- Nama repo yang disarankan soal: `nim_latres_D`
- Nama project saat ini: `toko_123230123_latres_d`
- NIM/password login: `123230124`
- API produk: `https://dummyjson.com/products`

## Fitur Aplikasi

1. Welcome page bertema pink sebelum masuk login/register.
2. Login dengan username bebas dan password wajib NIM `123230124`.
3. Register cepat dengan username bebas dan password wajib NIM.
4. Session login tersimpan memakai Shared Preferences, sehingga user tetap masuk saat aplikasi ditutup dan dibuka kembali selama belum logout.
5. Halaman utama memakai Bottom Navigation Bar dengan 2 menu:
   - Home
   - Profile
6. Halaman Home menampilkan:
   - Informasi username yang sedang login.
   - Tombol cart.
   - List produk dari API eksternal DummyJSON.
   - Navigasi ke halaman detail produk saat produk ditekan.
7. Halaman Detail Produk menampilkan informasi lengkap produk:
   - Gambar produk.
   - Nama, kategori, brand, harga, diskon, rating, deskripsi.
   - Stock/total quantity.
   - SKU, berat, dimensi, garansi, pengiriman, status, return policy, minimum order, dan tags.
   - Meta produk seperti barcode, QR code, created date, updated date.
   - Review produk dari API.
   - Fitur tambah/kurang quantity dengan aturan `0 < qty <= totalQty`.
   - Tombol Add to Cart.
8. Cart disimpan ke local database Hive.
9. Data cart dibedakan berdasarkan username yang login.
10. Halaman Cart menampilkan list produk cart milik user yang sedang login, tombol kurang/tambah quantity, dan tombol hapus item.
11. Halaman Profile menampilkan username, deskripsi aplikasi, dan tombol logout.

## Library yang Digunakan

- `http`: request data produk dari API eksternal.
- `shared_preferences`: menyimpan session username login.
- `hive` dan `hive_flutter`: menyimpan data cart lokal per username.
- `get`: state management sederhana dan named route.
- `cupertino_icons`: ikon bawaan Flutter.

## Struktur Folder

```text
lib/
  main.dart
  bindings/
    app_binding.dart
  controllers/
    auth_controller.dart
    cart_controller.dart
    product_controller.dart
  models/
    cart_item.dart
    product.dart
  pages/
    cart_page.dart
    home_page.dart
    login_page.dart
    product_detail_page.dart
    register_page.dart
    welcome_page.dart
  routes/
    app_pages.dart
    app_routes.dart
  services/
    auth_service.dart
    cart_service.dart
    product_service.dart
test/
  widget_test.dart
```

## Penjelasan Folder

- `lib/main.dart`: entry point aplikasi, inisialisasi Hive, Shared Preferences, service, dan routing awal berdasarkan session login.
- `lib/bindings/app_binding.dart`: mendaftarkan controller GetX yang dipakai aplikasi.
- `lib/controllers/auth_controller.dart`: mengatur state login, register, username session, dan logout.
- `lib/controllers/product_controller.dart`: mengatur loading, error, refresh, dan list produk dari API.
- `lib/controllers/cart_controller.dart`: mengatur list cart, total quantity, total harga, add cart, dan hapus cart.
- `lib/models/product.dart`: model data produk dari DummyJSON.
- `lib/models/cart_item.dart`: model data item cart yang disimpan ke Hive.
- `lib/routes/app_routes.dart`: daftar nama route aplikasi.
- `lib/routes/app_pages.dart`: daftar page GetX untuk setiap route.
- `lib/services/auth_service.dart`: logic login, register, session username, dan logout.
- `lib/services/product_service.dart`: request produk dari `https://dummyjson.com/products`.
- `lib/services/cart_service.dart`: logic tambah, ambil, hitung, dan hapus cart berdasarkan username.
- `lib/pages/welcome_page.dart`: halaman awal untuk memilih Login atau Register.
- `lib/pages/login_page.dart`: form login username bebas dan password NIM.
- `lib/pages/register_page.dart`: form register cepat.
- `lib/pages/home_page.dart`: halaman utama dengan Bottom Navigation Bar Home/Profile.
- `lib/pages/product_detail_page.dart`: detail produk lengkap dan Add to Cart.
- `lib/pages/cart_page.dart`: list cart per username dan hapus item.
- `test/widget_test.dart`: test sederhana untuk memastikan welcome page tampil pertama saat belum login.

## Cara Menjalankan

```bash
flutter pub get
flutter run
```

## Cara Login

1. Buka aplikasi.
2. Tekan Login atau Create Account.
3. Isi username bebas, misalnya `ayu`.
4. Isi password dengan NIM: `123230124`.
5. Setelah berhasil, aplikasi masuk ke halaman utama.

## Catatan Penyimpanan

- Session login tersimpan di Shared Preferences dengan key `current_username`.
- Cart tersimpan di Hive box `cart_items`.
- Key cart memakai gabungan username dan id produk, sehingga cart user A dan user B berbeda.
