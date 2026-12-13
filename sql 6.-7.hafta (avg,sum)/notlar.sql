-- =====================================================
-- 6.-7. HAFTA NOTLARI
-- =====================================================

-- -----------------------------------------------------
-- ROUND (yuvarlama)
-- -----------------------------------------------------
-- round(sayi)    → tam sayıya yuvarlar
-- round(sayi, 1) → virgülden sonra 1 basamak bırakır
-- round(sayi, 2) → virgülden sonra 2 basamak bırakır
-- Örnek: sayi = 33.1234
--   round(33.1234)    = 33
--   round(33.1234, 1) = 33.1
--   round(33.1234, 2) = 33.12
--   round(33.1234, 3) = 33.123
select round(33.1234), round(33.1234, 2);

-- -----------------------------------------------------
-- LIMIT
-- -----------------------------------------------------
-- limit 5    → ilk 5 kaydı getirir
-- limit 2, 1 → 2 kayıt atla, 1 tane getir
-- limit 3, 4 → 3 kayıt atla, 4 tane getir
-- (ilk sayı: kaç kayıt atlanacak, ikinci sayı: kaç kayıt getirilecek)

-- -----------------------------------------------------
-- AVG / SUM / MAX / MIN
-- -----------------------------------------------------
-- avg() → aritmetik ortalama
-- sum() → toplam
-- max() → en büyük değer, min() → en küçük değer

-- !NOTE! WHERE içinde sum, avg, max doğrudan KULLANILAMAZ,
-- iç içe sorgu (alt sorgu) yazmak gerekir:
--   where Tarih = (select max(Tarih) from filmler);

-- -----------------------------------------------------
-- BETWEEN
-- -----------------------------------------------------
-- between 2 and 3 → sınır değerler (2 ve 3) de DAHİLDİR

-- -----------------------------------------------------
-- SUBSTR (metnin bir parçasını alma)
-- -----------------------------------------------------
-- SUBSTR(metin_veya_sutun, baslangic, uzunluk)
-- SUBSTR('İzmir', 1, 3) → 'İzm'  (1. harften başla, 3 karakter al)
select substr('İzmir', 1, 3);

-- -----------------------------------------------------
-- TEKRAR ET
-- -----------------------------------------------------
-- 6. hafta 33. soru, 41. soru ve SUBSTR tekrarı
