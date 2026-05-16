# NovaStore Mini Katalog Uygulamasi

NovaStore Mini Katalog Uygulamasi, Flutter ile hazirlanmis basit bir egitim projesidir. Uygulama, urunleri demo bir API kaynagindan cekerek katalog seklinde listeler. API erisilemezse uygulama local dummy data ile calismaya devam eder.

Bu proje Flutter egitimi kapsaminda; widget yapisi, sayfa gecisleri, model olusturma, API'den veri cekme, GridView/SliverGrid ile listeleme, arama ve filtreleme, proje klasorleme mantigi ve basit state yonetimi konularini uygulamak amaciyla hazirlanmistir.

## Kullanilan Flutter Surumu

- Flutter 3.41.9
- Dart 3.11.5

## Proje Ozellikleri

- Ana sayfada urunlerin iki sutunlu katalog yapisi ile listelenmesi
- Urunlerin demo API uzerinden cekilmesi
- API basarisiz olursa local dummy data ile uygulamanin calismaya devam etmesi
- Search bar ile urun arama
- Urun tipi filtreleri ile urunleri filtreleme
- Urun kartina tiklandiginda urun detay sayfasina gecis yapilmasi
- Navigator.push ve MaterialPageRoute kullanimi
- Product model sinifi ile urun verilerinin duzenli tutulmasi
- Product.fromJson ile API verilerinin modele donusturulmesi
- Urun detay sayfasinda urun adi, kategori/tur etiketi, fiyat, puan ve aciklama gosterimi
- Sepete Ekle butonu ile urunun sepete eklenmesi
- Sepete ekleme islemi sonrasinda SnackBar bildirimi gosterilmesi
- Sepet sayfasinda urunlerin adetleriyle birlikte listelenmesi
- Sepette urun adedini artirma ve azaltma
- Sepetten urun kaldirma
- Sepeti temizleme
- Gercek odeme sistemi olmadan basit odeme onay simulasyonu
- Odeme onaylandiginda sepetin temizlenmesi ve basari bildirimi gosterilmesi
- Ekstra package, Firebase, database veya backend kurulumu kullanilmamasi

## API ve Veri Kullanimi

Uygulamada urun verileri asagidaki demo API adresinden cekilmektedir:

```text
https://wantapi.com/products.php
```

API'den gelen veriler `Product.fromJson` metodu ile uygulamadaki Product modeline donusturulur. API yaniti beklenen formatta degilse veya API'ye erisilemezse uygulama hata vermeden local dummy data kullanir.

Bu yaklasim sayesinde uygulama internet baglantisi veya API problemi olsa bile calismaya devam eder.

## Arama ve Filtreleme

Ana sayfada kullanici urun adina gore arama yapabilir. Ayrica urunler Telefon, Laptop, Kulaklik, Saat, Tablet, Aksesuar ve Ev gibi urun tiplerine gore filtrelenebilir.

Filtreleme islemi uygulama icinde local olarak yapilir. Her filtre degisiminde yeni bir API istegi gonderilmez.

## Sepet Sistemi

Sepet sistemi local state mantigi ile calismaktadir. Gercek bir database, backend veya odeme altyapisi kullanilmaz.

Sepet sayfasinda kullanici:

- Sepete eklenen urunleri gorebilir
- Urun adetlerini artirabilir
- Urun adetlerini azaltabilir
- Urunleri sepetten kaldirabilir
- Sepeti tamamen temizleyebilir
- Odeme onayi simulasyonu yapabilir

Odeme onayi butonu gercek bir odeme islemi yapmaz. Butona basildiginda sepet temizlenir ve kullaniciya odemenin basarili oldugunu belirten bir bildirim gosterilir.

## Klasor Yapisi

```text
lib/
  data/
    cart_store.dart
    dummy_products.dart
  models/
    product.dart
  pages/
    cart_page.dart
    home_page.dart
    product_detail_page.dart
  services/
    product_api_service.dart
  utils/
    product_type_helper.dart
  widgets/
    product_card.dart
  main.dart
```

## Calistirma Adimlari

1. Proje klasorune girin.

```bash
cd novastore_catalog
```

2. Flutter bagimliliklarini hazirlayin.

```bash
flutter pub get
```

3. Uygulamayi calistirin.

```bash
flutter run
```

Birden fazla cihaz varsa, cihaz listesini gormek icin:

```bash
flutter devices
```

Belirli bir cihazda calistirmak icin:

```bash
flutter run -d <device_id>
```

## Kontrol Komutlari

Kod formatini duzenlemek icin:

```bash
dart format lib test
```

Flutter analizini calistirmak icin:

```bash
flutter analyze
```

Testleri calistirmak icin:

```bash
flutter test
```

## Notlar

Bu uygulama egitim amacli hazirlanmistir. Gercek bir e-ticaret altyapisini temsil etmez. Urunler demo API uzerinden cekilir; API erisilemezse local dummy data kullanilir.

Sepet ve odeme islemleri yalnizca simulasyon olarak hazirlanmistir. Gercek odeme, kullanici hesabi, siparis kaydi, database veya backend baglantisi bulunmamaktadir.