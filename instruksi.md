# Submission: Food Recognizer App

> Kelas: Belajar Penerapan Machine Learning untuk Flutter — Dicoding Indonesia

---

## Daftar Isi

- [Pengantar](#pengantar)
- [Story: Bima dan Project Pertamanya](#story-bima-dan-project-pertamanya)
- [Tujuan](#tujuan)
- [Kriteria Submission](#kriteria-submission)
  - [Kriteria 1: Penerapan Fitur Pengambilan Gambar](#kriteria-1-penerapan-fitur-pengambilan-gambar)
  - [Kriteria 2: Penerapan Fitur Machine Learning](#kriteria-2-penerapan-fitur-machine-learning)
  - [Kriteria 3: Menyediakan Halaman Prediksi](#kriteria-3-menyediakan-halaman-prediksi)
- [Resources](#resources)
- [Ketentuan Berkas Submission](#ketentuan-berkas-submission)
- [Forum Diskusi](#forum-diskusi)
- [Ketentuan Proses Review](#ketentuan-proses-review)
- [Tips dan Trik](#tips-dan-trik)

---

## Pengantar

Selamat! Anda telah menyelesaikan seluruh materi kelas Belajar Penerapan Machine Learning untuk Flutter. Pencapaian ini adalah hasil dari dedikasi dan usaha keras Anda. Sampai tahap ini, Anda telah menyelesaikan beberapa materi:

- Machine Learning
- Fundamen Cerdas
- ML Kit
- LiteRT
- Generative AI

Untuk mengasah sekaligus memvalidasi kemampuan, ada asesmen berupa proyek yang harus Anda kerjakan. Asesmen ini menjadi hal penting bagi Anda untuk menguji seberapa paham terhadap materi yang sudah dipelajari. Dalam hal ini, Anda perlu membangun suatu aplikasi Flutter yang terintegrasi dengan machine learning. Nantinya, reviewer kami akan memeriksa pekerjaan Anda dan memberikan hasil review pada proyek yang dibuat.

## Story: Bima dan Project Pertamanya

Bima baru saja meraih kesempatan emas pertamanya, yaitu sebuah proyek ambisius menanti: membangun aplikasi Food Recognizer yang memanfaatkan kecanggihan kecerdasan buatan. Dengan berbekal pengetahuan tentang machine learning pada aplikasi, seperti ML Kit, LiteRT, dan bahkan Generative AI dengan Gemini, Bima yakin mampu menaklukkan tantangan ini.

Konsep aplikasi Food Recognizer sangatlah menarik. Bayangkan saja, cukup dengan sekali jepret, aplikasi ini mampu menebak jenis makanan yang terlihat pada kamera ponsel. Sungguh sebuah terobosan yang akan memudahkan siapa saja.

Saat mendapatkan project ini, Bima teringat akan hobi *traveling*-nya. Selama berkeliling ke beberapa kota di Indonesia, ia selalu penasaran dengan beragam kuliner khas daerah yang dia kunjungi. Dengan Food Recognizer, Bima berharap dapat dengan mudah mendapatkan informasi makanan tersebut dan membagikannya kepada teman-temannya.

Namun, sebelum membangun aplikasi ini, Bima menghadapi beberapa tantangan. Salah satu kendalanya adalah mencari model ML yang dapat mengenali makanan dengan tingkat akurasi tinggi. Sebagai Flutter developer, Bima akan kesulitan untuk membuat model tersebut karena butuh ribuan hingga jutaan foto makanan yang harus dikumpulkan olehnya. Belum lagi untuk mengumpulkan makanan di seluruh penjuru dunia.

Dengan berbekal materi tentang ML pada aplikasi mobile, Bima tidak perlu lagi memikirkan cara membuat model ML baru. Dia cukup mencari platform penyedia kumpulan model yang cocok sesuai dengan kebutuhan Bima. Alhasil, ia menemukan [model](https://www.kaggle.com/models/google/aiy/tfLite/vision-classifier-food-v1) dari Kaggle yang mampu mengklasifikasikan makanan.

## Tujuan

Tugas Anda adalah membantu Bima menyelesaikan project pertamanya. Anda cukup membuat aplikasi Flutter dengan model ML untuk mengenali suatu makanan. Melalui pemberian gambar, aplikasi mampu mengidentifikasi jenis makanan tersebut dengan akurasi yang tinggi.

Gambaran umum alur aplikasi yang akan dibuat terdiri dari beberapa halaman:

- **Photo Picker Page** — halaman untuk memilih/mengambil gambar makanan
- **Camera Page** — halaman kamera untuk mengambil gambar secara langsung
- **Cropping Page** — halaman untuk memotong (crop) bagian gambar
- **Result Page** — halaman hasil klasifikasi makanan
- **Detail Page** — halaman detail informasi makanan (referensi & nutrisi)

---

## Kriteria Submission

Setiap kriteria berat penilai 0 sampai 4 poin (pts). Untuk lulus dari submission, setidaknya Anda harus mendapatkan 2 poin di setiap kriteria. Submission akan ditolak jika masih terdapat kriteria dengan nilai 0 poin.

Ada tiga kriteria yang harus Anda penuhi untuk membangun aplikasi Flutter dengan machine learning.

### Kriteria 1: Penerapan Fitur Pengambilan Gambar

Anda diminta untuk membuat project yang memiliki fitur mengambil gambar. Tujuannya agar aplikasi dapat memproses gambar tersebut dan mampu mengidentifikasi makanan yang tertera pada gambar.

Adapun kompetensi yang dicapai dari pengerjaan kriteria ini sebagai berikut:

- Implementasi library `image_picker` untuk mengambil gambar dari galeri atau kamera.
- Implementasi fitur camera untuk mengambil gambar dari custom camera.

Berdasarkan kompetensi tersebut, inilah ketentuan pada kriteria penilaian yang harus dipenuhi dalam submission ini. Berikut adalah ketentuan kriteria 1.

**Reject (0 pts)**
- Tidak menyediakan fitur pengambilan gambar sama sekali.
- Aplikasi gagal meminta izin yang diperlukan untuk mengakses kamera atau galeri.
- Terjadi error saat mencoba menginisialisasi kamera atau membuka galeri.
- Gambar yang diambil/dipilih mengalami corrupt atau tidak valid sehingga tidak dapat ditampilkan.

**Basic (2 pts)**
- Memanfaatkan fitur pengambilan gambar dari kamera melalui library [`image_picker`](https://pub.dev/packages/image_picker).
- Gambar yang terpilih oleh pengguna muncul di halaman aplikasi.

**Skilled (3 pts)**
- Memenuhi ketentuan nilai sebelumnya.
- Menambahkan fitur crop untuk memotong bagian penting pada gambar melalui package [`image_cropper`](https://pub.dev/packages/image_cropper).

**Advanced (4 pts)**
- Memenuhi ketentuan nilai sebelumnya.
- Menambahkan fitur identifikasi gambar dengan camera stream atau camera feed dengan library [`camera`](https://pub.dev/packages/camera).

### Kriteria 2: Penerapan Fitur Machine Learning

Sebagaimana cerita Bima sebelumnya, Anda perlu membuat model ML untuk mengintegrasikannya ke dalam aplikasi Flutter. Terkait model ML, Anda dapat mengunduhnya lewat tautan berikut:

- [Model Food Classification](https://www.kaggle.com/models/google/aiy/tfLite/vision-classifier-food-v1)
- Sampel Gambar Makanan (tersedia di folder assets)

Kami sarankan agar model menguji dahulunya sebelum menerapkannya pada aplikasi Flutter. Gunakanlah beberapa contoh gambar yang sudah disediakan di atas memastikan aplikasi dapat memproses gambar dengan baik.

Adapun kompetensi yang dicapai dari pengerjaan kriteria ini sebagai berikut:

- Menerapkan framework TensorFlow Lite untuk mengidentifikasi suatu makanan.
- Menerapkan teknologi Firebase ML untuk menyimpan model pada cloud.

Berdasarkan kompetensi tersebut, inilah ketentuan pada kriteria penilaian yang harus dipenuhi dalam submission ini. Berikut adalah ketentuan kriteria 2.

**Reject (0 pts)**
- Tidak menggunakan model food classifier yang telah disediakan.
- Aplikasi crash atau mengalami error fatal saat mencoba melakukan inferensi.
- Tidak menerapkan berkas apapun dari Firebase ML, seperti `GoogleService-Info.plist`, `google-services.json`, atau `firebase_options.dart`.

**Basic (2 pts)**
- Memanfaatkan model food classifier yang telah disediakan.
- Menggunakan framework LiteRT mengintegrasikan model dengan aplikasi Flutter.
- Proses inferensi dilakukan setelah gambar diambil atau diproses secara *real-time* (menggunakan camera feed).

**Skilled (3 pts)**
- Memenuhi ketentuan nilai sebelumnya.
- Menggunakan `Isolate` untuk menjalankan proses inferensi dalam *background thread*.
- Pengunaan ini dilakukan agar UI tidak *freeze* saat inferensi dilakukan.

**Advanced (4 pts)**
- Memenuhi ketentuan nilai sebelumnya.
- Menerapkan **Firebase ML** untuk menyimpan model pada cloud.
- Aplikasi dapat mengunduh model dari Firebase ML secara dinamis.

### Kriteria 3: Menyediakan Halaman Prediksi

Anda diminta untuk membuat halaman prediksi yang menampilkan informasi terkait hasil deteksi makanan. Halaman ini akan memberikan informasi tambahan kepada pengguna setelah berhasil mengidentifikasi makanan.

Adapun kompetensi yang dicapai dari pengerjaan kriteria ini sebagai berikut:

- Memberikan informasi yang relevan kepada pengguna terkait suatu makanan melalui Web API eksternal.
- Menerapkan framework Generative AI dengan Gemini API untuk mendeskripsikan makanan.

Berdasarkan kompetensi tersebut, inilah ketentuan pada kriteria penilaian yang harus dipenuhi dalam submission ini. Berikut adalah ketentuan kriteria 3.

**Reject (0 pts)**
- Tidak menyediakan halaman informasi detail makanan.
- Halaman informasi detail ada, tetapi kosong atau tidak menampilkan informasi yang relevan dengan hasil deteksi.

**Basic (2 pts)**
- Halaman ini menampilkan **informasi dasar** terkait hasil deteksi makanan, meliputi:
  - foto/gambar makanan yang diidentifikasi (gambar yang diambil pengguna)
  - nama makanan hasil inferensi/prediksi model ML
  - confidence score dari hasil inferensi (dalam bentuk persentase atau format lain yang mudah dipahami)
- Tata letak informasi di halaman detail sederhana dan mudah dibaca.

**Skilled (3 pts)**
- Memenuhi ketentuan nilai sebelumnya.
- Menambahkan informasi **referensi** dari **MealDB API** berdasarkan nama makanan hasil inferensi. Misalnya, makanan hasil inferensi adalah "Burger", Anda perlu mencari referensi yang *related* atau berhubungan dengan hasil inferensi tersebut lewat endpoint [Search](https://www.themealdb.com/api.php#:~:text=in%20the%20URL-,Search%20meal%20by%20name,-www.themealdb.com).
- Informasi yang ditampilkan dari API ini minimal mencakup hal berikut:
  - Nama makanan (strMeal).
  - Foto makanan (strMealThumb).
  - Bahan makanan (strIngredientX atau strMeasureX).
  - Langkah-langkah pembuatan (strInstructions).

**Advanced (4 pts)**
- Memenuhi ketentuan nilai sebelumnya.
- Menambahkan informasi **nutrisi** berdasarkan nama hasil inferensi dari **Gemini API**.
- Informasi yang ditampilkan dari API ini minimal mencakup hal berikut:
  - Kalori.
  - Karbohidrat.
  - Lemak.
  - Serat.
  - Protein.
- Tidak harus menyematkan API Key pada project.

---

## Resources

Beberapa tautan yang bisa digunakan saat mengerjakan submission:

- [Starter Project Submission](#) *(lihat tautan pada halaman submission Dicoding)*
- [Model Food Prediction](https://www.kaggle.com/models/google/aiy/tfLite/vision-classifier-food-v1)
- Sampel Gambar Makanan *(lihat tautan pada halaman submission Dicoding)*
- [TheMealDB.com - Free Recipe API](https://www.themealdb.com/api.php#:~:text=in%20the%20URL-,Search%20meal%20by%20name,-www.themealdb.com)
- Referensi Pengembangan Aplikasi dengan Gemini API *(lihat tautan pada halaman submission Dicoding)*

## Ketentuan Berkas Submission

Beberapa poin yang perlu diperhatikan ketika mengirimkan berkas submission:

- Menggunakan bahasa pemrograman **Dart** dan framework **Flutter**.
- Mengirimkan pekerjaan Anda dalam bentuk folder Proyek Android Studio yang telah diarsipkan (**ZIP**).

Sebelum mengirimkan proyek, pastikan Anda sudah melakukan clean project Flutter:

- Pastikan menggunakan aset dengan ukuran file tidak melebihi **5 MB**.
- Hapus folder **build** pada project Flutter.
- Jalankan perintah `flutter clean` pada terminal IDE Anda.
- Lakukan kompresi project menjadi berkas ZIP. Pastikan untuk tidak menjalankan aplikasi atau melakukan build lagi setelah proses cleaning.
- Cek kembali penggunaan **aset** dan folder **build** dalam zip agar berkas **ZIP** tidak melebihi **25 MB**.
- Silakan submit berkas ZIP tersebut menggunakan platform Dicoding.

## Forum Diskusi

Jika mengalami kesulitan, Anda bisa menanyakan langsung ke forum diskusi:
👉 https://www.dicoding.com/academies/758/discussions

## Ketentuan Proses Review

Beberapa hal yang perlu Anda ketahui mengenai proses review:

- Tim Reviewer akan mengulas submission Anda dalam waktu **selambatnya 3 (tiga) hari kerja** (tidak termasuk Sabtu, Minggu, dan hari libur nasional).
- **Tidak disarankan** untuk melakukan **submit berkali-kali** karena akan memperlama proses penilaian.
- Anda akan mendapatkan notifikasi hasil review submission via email. Status submission juga bisa dilihat dengan mengecek di halaman submission.

---

## Tips dan Trik

Ketika mengerjakan submission, mungkin Anda mengalami beberapa kendala. Oleh karena itu, kami mengumpulkan beberapa kendala yang sering diterima siswa-siswa lain. Agar kendala tersebut tidak terulang kepada Anda, kami telah mengumpulkan tips untuk menanggulanginya.

### Penggunaan Starter Project

Ketika menggunakan starter project, Anda akan menemukan tampilan aplikasi seperti berikut: **Food Recognizer App** (halaman awal) dan **Hasil Page** (halaman hasil).

Anda dapat memanfaatkan latihan yang ada dalam membangun aplikasi untuk submission ini. Berikut referensinya:

- Latihan Image Classification dengan Konsep Cloud-based ML
- Latihan Membuat Image Classification App dengan LiteRT
- Latihan Firebase ML untuk Custom Model Deployment

### Persiapan Model ML

Sebagaimana penjelasan sebelumnya, Anda perlu menggunakan model ML yang sudah disediakan. Model ini dibuat untuk mengidentifikasi macam-macam makanan dan gambar. Model ini memiliki spesifikasi seperti:

- Input model berupa gambar berukuran 224 x 224 RGB.
- Output model berupa probabilitas sebanyak 2023 macam makanan.
- Model tidak dapat dipakai untuk menentukan makanan diluar dari 2023 jenis makanan.
- Model tidak cocok untuk menerjemahkan bahan-bahan makanan.
- Model tidak mampu memperkirakan nutrisi pada makanan.
- Model tidak mengidentifikasi gambar non-makanan.

Informasi di atas menjadi landasan dalam mengerjakan submission, jadi pastikan Anda memegang teguh informasi model ini di atas ketika membangun model ini.

### Persiapan Image Preprocessing

Untuk melakukan klasifikasi dengan sumber gambar statis (bukan *camera feed*), ada tahapan yang perlu diperhatikan. Ketika mengonversi image menjadi sumber gambar statis, Anda memerlukan konversi menggunakan utilitas `imageUtils.convertCameraImage(cameraImage)`.

Ketika menggunakan sumber gambar statis, Anda perlu memenuhi kebutuhan model dengan cara memodifikasi ukuran gambar sesuai kebutuhan model. Setelah itu, Anda dapat memproses gambar tersebut melalui method `decodeImageFile()` sebelum diproses lebih lanjut.

Kini, Anda sudah bisa melakukan inferensi model.

### Penggunaan MealDB API dan Gemini API

Apabila ingin menyelesaikan submission dengan nilai maksimal, Anda perlu memikirkan bagaimana kedua API tersebut dapat diintegrasikan. Ada fitur yang perlu dilengkapi terkait informasi makanan agar berhubungan dengan MealDB API. Ada beberapa penjelasan dari API tersebut.

Pertama, kita fokus pada pengembangan fitur yang berhubungan dengan MealDB API. Ada *endpoint* yang bisa Anda gunakan:

- **Search Meal By Name**: tujuannya mencari beberapa resep berdasarkan nama makanan.
- **Lookup Full Meal Details by ID**: tujuannya menemukan resep berdasarkan id makanan.

Kedua API tersebut bisa digunakan pada tahap kriteria ke-3, tujuannya untuk membantu mendapatkan resep resep dari makanan yang teridentifikasi. Anda dapat memanfaatkan resep ini sebagai bahan referensi makanan agar dapat ditampilkan pada aplikasi.

Beranjak ke fitur berikutnya, yaitu mendapatkan informasi dari Gemini API. Berikut adalah contoh konfigurasi Gemini API yang bisa digunakan.

Contoh **System instructions**:
> "Saya adalah suatu mesin yang mampu mengidentifikasi nutrisi gizi dari laboratorium makanan. Hal yang dibutuhkan adalah nama makanan, kalori, karbohidrat, lemak, serat, dan protein dalam bentuk gram."

Contoh **Prompt**:
> Nama makanan sesuai *#FoodName*.

Contoh **Structured output**: berupa objek JSON yang mendeskripsikan nutrisi makanan sesuai daftar pada Kriteria 3 (kalori, karbohidrat, lemak, serat, protein).

Konfigurasi di atas hanya contoh yang bisa digunakan, output yang dihasilkan oleh Gemini API menyesuaikan dengan kriteria submission.

### Mengelola Respons Web API

Berbicara dengan Web API, pastinya Anda perlu berinteraksi dengan respons dari API. Ada tips menarik yang bisa Anda gunakan. Silakan gunakan **Postman** untuk mengecek respons API dengan mudah. Postman memungkinkan Anda mengirim *request* HTTP, melihat *response* dengan berbagai format, serta melakukan *validasi* skema data selama pengembangan aplikasi.

Lalu, ada hal lain yang perlu Anda lakukan ketika berinteraksi dengan Web API, yaitu **JSON Serialization**. Ini adalah proses ketika data format JSON diubah menjadi objek dart agar mudah digunakan, sehingga aplikasi mengembalikan objek format JSON ke dalam bentuk objek yang dikenali oleh Dart.

Ada tips lainnya yang bisa Anda manfaatkan ketika melakukan proses generate model dari data JSON, yaitu menggunakan tools **Quicktype**. Quicktype adalah tools yang membantu Anda dalam proses generate kode model dari data JSON, seperti dari JSON, dan GraphQL, ini bisa menjadi solusi terkait model data JSON ke dalam kelas Dart.

---

## Referensi Tautan Lengkap

| Nama | Tautan |
|---|---|
| Model Food Classification (Kaggle) | https://www.kaggle.com/models/google/aiy/tfLite/vision-classifier-food-v1 |
| image_picker | https://pub.dev/packages/image_picker |
| image_cropper | https://pub.dev/packages/image_cropper |
| camera | https://pub.dev/packages/camera |
| TheMealDB - Free Recipe API | https://www.themealdb.com/api.php#:~:text=in%20the%20URL-,Search%20meal%20by%20name,-www.themealdb.com |
| Forum Diskusi Dicoding | https://www.dicoding.com/academies/758/discussions |