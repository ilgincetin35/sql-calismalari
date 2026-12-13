# SQL Çalışmaları

Haftalık SQL (MySQL) çalışmalarım ve notlarım.

| Klasör | Konular |
|---|---|
| `sql 6.-7.hafta (avg,sum)` | ROUND, LIMIT, AVG, SUM, BETWEEN, SUBSTR |
| `sql 8.hafta` | Alt sorgular (subquery), COUNT, birden fazla tabloyu birleştirme, GROUP BY |

---

## Notlarım

### ROUND
- `round(sayi)` sayıyı tam sayıya yuvarlar → `round(33.1234)` = `33`
- `round(sayi, 1)` virgülden sonra 1 basamak bırakır
- `round(sayi, 2)` = `33.12`, `round(sayi, 3)` = `33.123`

### LIMIT
- `limit 5` → ilk 5 kaydı getirir
- `limit 2, 1` → 2 kayıt atla, 1 tane getir
- `limit 3, 4` → 3 kayıt atla, 4 tane getir

### AVG / SUM / MAX
- `avg()` aritmetik ortalamayı alır, `sum()` toplar, `max()` en büyük değeri verir.
- ⚠️ `WHERE` içinde `sum`, `avg`, `max` doğrudan kullanılamaz; **iç içe sorgu** gerekir:
  ```sql
  select * from filmler
  where Tarih = (select max(Tarih) from filmler);
  ```

### BETWEEN
- `between 2 and 3` dediğinde sınır değerler (**2 ve 3**) de dahildir.

### SUBSTR
- `SUBSTR(metin_veya_sutun, baslangic, uzunluk)`
- `SUBSTR('İzmir', 1, 3)` → `'İzm'` (1. harften başla, 3 karakter al)

### COUNT + GROUP BY
- `count()` gibi bir toplama fonksiyonunun yanında normal sütunlar da seçiliyorsa, o sütunlar **`GROUP BY`** içine yazılmalı. Yoksa MySQL ya hata verir ya da tüm satırları tek satırda toplar.
  ```sql
  select filmler.Ad, filmler.Tarih, count(oyuncu_film.Oyuncu_ID) as oyuncu_sayisi
  from filmler, oyuncu_film
  where oyuncu_film.Film_ID = filmler.Film_ID
    and filmler.Tarih = (select max(Tarih) from filmler)
  group by filmler.Film_ID, filmler.Ad, filmler.Tarih
  order by oyuncu_sayisi;
  ```

### Birden fazla tabloyu birleştirme
- `from tablo1, tablo2, ara_tablo` yazıp `where` içinde ID'leri eşleştirerek tablolar bağlanır:
  `oyuncu_film.Film_ID = filmler.Film_ID and oyuncu_film.Oyuncu_ID = oyuncular.Oyuncu_ID`
