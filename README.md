# SQL Çalışmaları

Haftalık SQL (MySQL) çalışmalarım ve notlarım.

| Klasör | Konular |
|---|---|
| `sql 6.-7.hafta (avg,sum)` | ROUND, LIMIT, AVG, SUM, BETWEEN, SUBSTR |
| `sql 8.hafta` | CONCAT, ORDER BY, IN / NOT IN, LIKE, BETWEEN, MIN / MAX, AVG, COUNT, GROUP BY, DISTINCT, alt sorgular, birden fazla tabloyu birleştirme |
| `sql 9.hafta` | NOW(), EXTRACT (yıl), yaş hesabı, DATEDIFF, DAYNAME, tarihten ortalama yaş (GROUP BY) |
| `sql 10.hafta` | COUNT + GROUP BY (ONLY_FULL_GROUP_BY), ORDER BY + LIMIT 1, EXTRACT (ay / gün), LIKE ile tarih filtresi (`_`), CONCAT ile metin ekleme |
| `sql 11.hafta` | DDL (CREATE, ALTER, DROP, TRUNCATE, RENAME) ve DML (INSERT, UPDATE, DELETE) komutları |
| `sql 12.hafta` | GROUP BY + COUNT, birden fazla tabloda JOIN (where ile), IN, LIKE (`a%`), EXTRACT (yıl / ay), alt sorgu, ROUND + yüzde hesabı, NOT IN, MAX / MIN, yaş aralığı filtresi |

---

## Notlarım

## 6.-7. hafta

### ROUND
- `round(sayi)` sayıyı tam sayıya yuvarlar → `round(33.1234)` = `33`
- `round(sayi, 1)` virgülden sonra 1 basamak bırakır → `33.1`
- `round(sayi, 2)` = `33.12`, `round(sayi, 3)` = `33.123`

### LIMIT
- `limit 5` → ilk 5 kaydı getirir
- `limit 2, 1` → 2 kayıt atla, 1 tane getir
- `limit 3, 4` → 3 kayıt atla, 4 tane getir
- İlk sayı: kaç kayıt atlanacak, ikinci sayı: kaç kayıt getirilecek.

### AVG / SUM
- `avg()` aritmetik ortalamayı alır, `sum()` toplar.
- ⚠️ `WHERE` içinde `sum`, `avg`, `max` doğrudan kullanılamaz; **iç içe sorgu** gerekir (aşağıda MIN / MAX'a bak).

### BETWEEN (sayılarla)
- `between 2 and 3` dediğinde sınır değerler (**2 ve 3**) de dahildir.

### SUBSTR
- `SUBSTR(metin_veya_sutun, baslangic, uzunluk)`
- `SUBSTR('İzmir', 1, 3)` → `'İzm'` (1. harften başla, 3 karakter al)

### Tekrar et
- 6. hafta 33. soru, 41. soru ve SUBSTR tekrarı

## 8. hafta

### CONCAT ve AS (takma ad)
- `concat()` farklı sütunları tek bir metinde birleştirir; `as` ile sonuç sütununa isim verilir.
  ```sql
  select concat(Ad, " ", Soyad) as oyuncu_ad_soyad
  from oyuncular;
  ```
- İki tabloda aynı isimli sütun varsa (`filmler.Ad`, `turler.Ad`) `as film_adi`, `as tur_adi` diye ayırmak sonucu okunur yapar.

### ORDER BY
- `asc` → artan (A'dan Z'ye, küçükten büyüğe). Varsayılan budur, yazmasan da olur.
- `desc` → azalan (Z'den A'ya, büyükten küçüğe).
- Birden fazla sütun yazılabilir: `order by Ad, Soyad` → önce ada, ad aynıysa soyada göre sıralar.

### IN / NOT IN ve "eşit değil"
- Birçok `or` yerine `in` kullanılabilir:
  ```sql
  where Ad = "Dram" or Ad = "Komedi"
  where Ad in ("Dram", "Komedi")        -- aynı sonuç
  ```
- "Dram olmayanlar" için 4 yol da aynı işi yapar:
  `Ad != "Dram"` · `Ad <> "Dram"` · `not Ad = "Dram"` · `Ad not in ("Dram")`
- MySQL'de metin karşılaştırması genelde büyük/küçük harfe duyarsızdır: `"dram"` = `"Dram"`.

### LIKE
- `%` → herhangi sayıda karakter.
- `like "c%"` → C ile **başlayan**
- `like "%ol%"` → içinde "ol" **geçen**
- (`like "%a"` → a ile **biten**)

### BETWEEN (harflerle) ⭐ önemli soru
- Harflerde `between` alfabetik sıraya göre karşılaştırır ve `%` burada joker karakter **değildir**.
- `Ad between "c%" and "m%"` → C ile başlayan adlar gelir ama **M ile başlayanlar gelmez** (çünkü "Mehmet" > "m%"). Yani ilk harf dahil, ikinci harf dahil değil gibi davranır.
- Doğrusu: adın sadece ilk harfini `substr` ile alıp karşılaştırmak:
  ```sql
  where substr(Ad, 1, 1) between "c" and "m"       -- C'den M'ye (M dahil)
  where substr(Ad, 1, 1) not between "c" and "m"   -- tersi
  ```

### Yorum satırları
- MySQL'de `--` işaretinden sonra **boşluk** olmalı: `-- not` ✅ · `--not` ❌ (hata verir).

### MIN / MAX ve alt sorgu
- `max()` en büyük, `min()` en küçük değeri verir. İkisi aynı sorguda kullanılabilir:
  ```sql
  select max(Tarih) as en_yeni, min(Tarih) as en_eski from filmler;
  ```
- En yüksek puanlı filmin **tüm bilgileri** için alt sorgu gerekir (`where IMDB_Puan = max(...)` yazılamaz):
  ```sql
  select * from filmler
  where IMDB_Puan = (select max(IMDB_Puan) from filmler);
  ```

### AVG + ROUND
- Ortalamayı yuvarlamak için iki fonksiyon iç içe yazılır:
  ```sql
  select round(avg(IMDB_Puan))    from filmler;   -- tam sayı
  select round(avg(IMDB_Puan), 1) from filmler;   -- virgülden sonra 1 hane
  ```
- Ortalamanın altındaki/üstündeki filmler için yine **alt sorgu** gerekir:
  ```sql
  select * from filmler
  where IMDB_Puan < (select avg(IMDB_Puan) from filmler)
  order by IMDB_Puan desc;
  ```
- Soruda "virgülden sonra kaç hane" istendiğine dikkat et, `round(..., 1)` ile `round(..., 2)` farklı sonuç verir.

### COUNT
- `count(sütun)` → kaç satır olduğunu sayar: `select count(Oyuncu_ID) from oyuncular;`
- `where` ile birlikte: "2010'dan sonra kaç film var?" → `select count(Film_ID) from filmler where Tarih > 2010;`

### GROUP BY ⭐ "her ... için kaç / ortalama" soruları
- Soruda **"her türde", "her oyuncu", "her yıl"** geçiyorsa → `group by` gerekir. Gruplanan sütun "her"den sonra gelen şeydir.
  ```sql
  -- Her yıl kaç film yapılmış?
  select Tarih, count(Film_ID)
  from filmler
  group by Tarih
  order by Tarih;
  ```
- `count()` / `avg()` yanında normal bir sütun da seçiliyorsa o sütun **`group by`** içinde olmalı. Yoksa MySQL ya hata verir ya da tüm satırları tek satırda toplar.
- Gruplarken **ID'ye göre** gruplamak daha güvenli (`group by turler.Tur_ID`); iki farklı oyuncunun adı aynı olabilir ama ID'leri aynı olamaz.
- Takma adı `order by` içinde kullanabilirsin: `count(...) as sayi ... order by sayi desc`.

### DISTINCT ⭐ önemli
- `distinct` aynı değeri **bir kez** sayar.
- "Her oyuncunun oynadığı **tür** sayısı": Tom Hanks'in 3 dram filmi varsa `count(Tur_ID)` dram'ı 3 kez sayar; `count(distinct Tur_ID)` 1 kez sayar.
  ```sql
  select concat(Ad, " ", Soyad) as oyuncu, count(distinct turler.Tur_ID) as sayi
  ...
  group by oyuncular.Oyuncu_ID;
  ```
- Aynı durum "her türde kaç oyuncu" için de geçerli: bir oyuncu aynı türde 2 filmde oynadıysa `distinct` olmadan 2 kez sayılır.
- Kısaca: **birden fazla tabloyu birleştirip sayıyorsan, aynı şeyi iki kez sayıyor musun diye kontrol et.**

### İki alt sorgunun farkı
- "Dram türündeki en yeni ve en eski film arasında kaç yıl var?" → iki alt sorgu birbirinden çıkarılabilir:
  ```sql
  select (select max(Tarih) from ... where turler.Ad = "Dram")
       - (select min(Tarih) from ... where turler.Ad = "Dram") as yil_farki;
  ```

### Birden fazla tabloyu birleştirme
- Filmler ↔ oyuncular ve filmler ↔ türler doğrudan değil, **ara tablolar** (`oyuncu_film`, `film_tur`) üzerinden bağlı.
- `from` içine tüm tabloları yazıp `where` içinde ID'leri eşleştirerek bağlanır:
  ```sql
  select filmler.Ad as film_adi, turler.Ad as tur_adi
  from filmler, turler, film_tur
  where film_tur.Film_ID = filmler.Film_ID
    and film_tur.Tur_ID  = turler.Tur_ID;
  ```
- Ara tablonun her iki ID'sini de eşleştirmeyi unutma; biri eksik kalırsa her satır her satırla eşleşir ve sonuç gereksiz büyür.
- Ek koşullar (`and turler.Ad in (...)`, `and Ad = "Tom"`) bu eşleştirmelerin yanına `and` ile eklenir.

## 9. hafta

### NOW() ve yaş hesabı
- `now()` şu anki tarihi verir (`CURRENT_TIMESTAMP` aynı işi yapar).
- Yaş = bu yıl − doğum yılı:
  ```sql
  select ad, extract(year from now()) - extract(year from dogum_tarihi) as yas
  from personel;
  ```
- Ortalama yaş için hesaplanan yaş ifadesi `avg()` içine yazılır, sonra `round()` ile yuvarlanır: `round(avg(...))`.
- Her birim / meslek için ortalama yaş: aynı sorguya `group by birim.birim_kodu` (veya `meslekler.meslek_kodu`) eklenir.

### DATEDIFF
- `datediff(tarih1, tarih2)` iki tarih arasındaki farkı **gün** cinsinden verir.
- ⚠️ Yaş için kullanılmaz; yıl farkı için `extract(year ...)` çıkarması yapılır.

### DAYNAME (haftanın günü)
- `dayname(tarih)` günün adını verir. Türkçe yazması için önce:
  ```sql
  set lc_time_names = "tr_TR";
  ```

### Min / max yaş
- En genç: `min(yaş ifadesi)`, en yaşlı: `max(yaş ifadesi)`.
- İkisinin farkı iki alt sorguyla bulunur: `(select max(...) from personel) - (select min(...) from personel)`.

## 10. hafta

### COUNT + GROUP BY ve ONLY_FULL_GROUP_BY
- `count(sütun)` gruptaki kayıt sayısını verir; "her X için" için `group by` kullanılır.
- `group by`'da olmayan ve toplama fonksiyonunda da olmayan bir sütun seçilirse MySQL hata verir (`ONLY_FULL_GROUP_BY`).
  - Çözüm: sütunu `group by`'a ekle → `group by ders.ders_kodu, ders.ders_adi`.

### ORDER BY + LIMIT 1 ile tek kayıt
- `order by dogum_tarihi desc limit 1` → en genç kişiyi verir.
- ⚠️ Aynı tarihte birden fazla kişi varsa `limit 1` sadece **birini** getirir. Hepsi için alt sorgu kullan:
  ```sql
  select * from ogrenci
  where dogum_tarihi = (select max(dogum_tarihi) from ogrenci);
  ```

### EXTRACT ile ay ve gün
- `extract(month from tarih)`, `extract(day from tarih)` ile ay ve gün alınır.
- `where` içinde doğrudan kullanılabilir; alt sorguya gerek yoktur:
  ```sql
  where extract(month from dogum_tarihi) = 4     -- Nisan doğanlar
  ```

### LIKE ile tarih filtresi (`_`)
- `_` **tek** karakter demektir (`%` ise herhangi sayıda karakter).
- Tarih `YYYY-MM-DD` formatında saklanıyorsa ay 6-7. karakterdedir:
  ```sql
  where dogum_tarihi like "_____04%"   -- 5 tane _ , sonra 04 → Nisan
  ```

### DATEDIFF ile gün farkı
- İki kişinin doğum tarihi farkı kaç gün: `datediff(tarih1, tarih2)`. Sonuç **gün** olur.

### CONCAT ile sayıya metin ekleme
- `concat(sayi, " puan")` sonucu metin yapar: `52 puan`.
- Boşluklu takma ad tırnakla yazılır: `count(...) as "öğrenci sayısı"`.

## 11. hafta

### DDL ve DML nedir?
- **DDL (Data Definition Language):** Tabloların **yapısını** değiştirir (tablo oluşturma, sütun ekleme, silme). Veriye dokunmaz, tablonun şeklini değiştirir.
- **DML (Data Manipulation Language):** Tablonun **içindeki verileri** ekler, değiştirir, siler.
- Not: `select` sorgusu da teknik olarak DML'dir (DQL olarak da anılır); bu haftaki notlarda ağırlık `insert / update / delete` üzerinde.

### DDL komutları
- `create table` → yeni tablo oluşturur.
- `alter table` → mevcut tabloda değişiklik yapar (sütun ekle / sil / değiştir).
  ```sql
  alter table ogrenci add telefon varchar(15);   -- yeni sütun ekle
  alter table ogrenci drop yil;                  -- sütunu sil
  ```
  - `add` için sütunun tabloda **olmaması** gerekir (zaten varsa hata verir).
  - `drop` için sütunun tabloda **olması** gerekir (yoksa hata verir).
- `drop table` → tabloyu **tamamen** siler (yapısı ve verisi gider).
- `truncate table` → tablonun tüm verisini siler, tablo yapısı kalır.
- `rename table` → tablo adını değiştirir.
- ⚠️ DDL komutları geri alınamaz; MySQL'de DDL komutları otomatik commit edilir.

### DML komutları
- `insert into` → tabloya yeni kayıt ekler:
  ```sql
  insert into ogrenci (ogrenci_no, ad, soyad) values (1001, "Damla", "Yılmaz");
  ```
- `update` → mevcut kaydı değiştirir. **`where` yazmazsan tüm satırlar güncellenir.**
  ```sql
  update ogrenci set soyad = "Demir" where ogrenci_no = 1001;
  ```
- `delete from` → kaydı siler. Yine **`where` olmadan tüm satırlar silinir.**
  ```sql
  delete from ogrenci where ogrenci_no = 1001;
  ```

### DELETE / TRUNCATE / DROP farkı
- `delete` → sadece seçilen satırları siler (`where` ile), tablo yapısı ve sütunlar kalır.
- `truncate` → tüm satırları siler, `where` kullanılamaz, daha hızlıdır.
- `drop` → tabloyu yapısıyla birlikte siler.

## 12. hafta

### ⭐⭐⭐ Önemli: Yaş aralığı (20-25 yaş)
- Yaş = bu yıl − doğum yılı. Bu ifade `where` içinde `between` ile filtrelenir:
  ```sql
  select *
  from calisan
  where extract(year from now()) - extract(year from calisan.dogum_tarihi) between 20 and 25;
  ```
- ⚠️ Soruda "yaş" geçtiği için doğum yılı değil, yaşın kendisi (yukarıdaki fark) filtrelenir.

### ⭐⭐ Önemli: Her bölümde en yaşlı çalışan
- En yaşlı = en **eski** doğum tarihi → `min(dogum_tarihi)`. (En genç için `max` kullanılır.)
- "Her bölümde" → `group by bolum.bolum_id` zorunlu. Alt sorgu `in` ile birden fazla değer döndüğü için `=` yerine `in` kullan:
  ```sql
  select *
  from calisan
  where calisan.dogum_tarihi in (select min(calisan.dogum_tarihi)
                                 from calisan, bolum
                                 where calisan.bolum_id = bolum.bolum_id
                                 group by bolum.bolum_id);
  ```

### ⭐⭐ Önemli: Derin Yılmaz'ın izin gün sayısı
- İzin gün sayısı = bitiş tarihi − başlangıç tarihi (`datediff`). Sütun adlarını tablodan kontrol et (`izin_bitis` / `izin_baslangic`).
- Kişi filtresi, çalışan adı ve soyadı ile yapılır: `calisan.calisan_ad = "derin" and calisan.calisan_soyad = "yılmaz"`.
- ⚠️ Başlangıç ve bitiş gününü de sayıyorsan sonuca `+ 1` eklemen gerekebilir; soruda ne istendiğine bak.

### GROUP BY + COUNT (her ... için)
- "Her bölümde kaç çalışan" → `count(calisan.calisan_id)` + `group by bolum.bolum_id`.
- "Her izin türünde kaç çalışan izin almış" → `group by izinler.izin_tur_id`.
- "Her yıl kaç çalışan izin kullanmış" → `group by extract(year from izinler.izin_baslangic)`.

### Tablo birleştirme (where ile)
- İki tablo `from calisan, bolum` gibi yazılır, bağlantı `where calisan.bolum_id = bolum.bolum_id` ile kurulur.
- Üç tablo gerektiğinde ara tablo (`izinler`) ve `izin_tur` de aynı şekilde eşleştirilir.

### ROUND ile yüzde
- Yüzde = (parça / toplam) × 100. Virgülden sonra kaç hane istendiğine dikkat et:
  ```sql
  select round(parca / toplam * 100, 1);   -- virgülden sonra 1 hane
  ```
- Parça ve toplam ayrı alt sorgularla bulunur.

### NOT IN ile "kullanmayan" kayıtlar
- "İzin kullanmayan çalışanlar" → `calisan_id not in (select calisan_id from izinler)`.

### LIKE ile harf filtresi
- `like "a%"` → A harfiyle başlayan. `count(*)` ile sayısı alınır.

### EXTRACT ile yıl / ay
- `extract(year from tarih) > 2000` → 21. yüzyıl; `between 1900 and 1999` → 20. yüzyıl.
- `extract(month from tarih)` ile her ay için gruplama yapılır.
