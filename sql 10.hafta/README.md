# SQL 10. hafta

Konular: COUNT + GROUP BY, birden fazla tabloyu WHERE ile eşleştirme, takma ad (AS), ORDER BY, MAX ile en genç kaydı bulma.

## Notlarım

### COUNT + GROUP BY
- `count(sutun)` gruptaki kayıt sayısını verir.
- `group by` ile "her X için" sayılar alınır: her ders için öğrenci sayısı, her öğrenci için ders sayısı, her hoca için ders sayısı.
- `group by` içinde olmayan ve toplama fonksiyonu da olmayan sütun seçilirse MySQL hata verebilir (`ONLY_FULL_GROUP_BY`). Grupla birlikte gösterilen sütun ya `group by`'a eklenmeli ya da bir toplama fonksiyonu içinde olmalı.

### Birden fazla tablo (WHERE ile eşleştirme)
- `from ders, notlar where ders.ders_kodu = notlar.ders_kodu` → iki tabloyu ortak sütun üzerinden eşleştirir.
- Tablo adını sütunun önüne yazmak (`ogrenci.ogrenci_no`) iki tabloda aynı isimli sütunlarda hatayı önler.

### Takma ad (AS) ve ORDER BY
- `count(...) as ogrenci_sayisi` ile sonuç sütununa isim verilir.
- Takma ad `order by` içinde de kullanılabilir: `order by ogrenci_sayisi desc`.
- Boşluklu takma ad için tırnak kullan: `as "ders sayısı"`.
- `asc` artan, `desc` azalan.

### CONCAT ile ad soyad
- `concat(ad, " ", soyad)` ad ve soyadı tek hücrede birleştirir.

### Tek kayıt bulma (en genç öğrenci)
- En genç = en büyük doğum tarihi.
- Yöntem 1: `where dogum_tarihi = (select max(dogum_tarihi) from ogrenci)` → aynı tarihte birden fazla kişi varsa hepsini getirir.
- Yöntem 2: `order by dogum_tarihi desc limit 1` → sadece bir kişi getirir.

### Dikkat
- Metin karşılaştırmalarında MySQL genelde büyük/küçük harfe duyarsızdır.
- 1. soruda `ders.ders_adi` seçilip `group by notlar.ders_kodu` yazıldı. `ONLY_FULL_GROUP_BY` açıkken bu hata verir; `group by ders.ders_kodu, ders.ders_adi` şeklinde yazmak daha güvenli.
