--1. Her dersteki öğrenci sayısını bulunuz. En çok öğrencisi olan dersten en aza sıralayınız. (ders adı, ders kodu, öğrenci sayısı kolonları ile bulunuz.)
SELECT ders.ders_adi, notlar.ders_kodu, COUNT(notlar.ogrenci_no) as ogrenci_sayısı
FROM ders, notlar
WHERE ders.ders_kodu=notlar.ders_kodu
GROUP BY notlar.ders_kodu
ORDER BY ogrenci_sayısı DESC;
--Her öğrencinin aldığı ders sayısını bulunuz. (öğrenci no, tek hücrede öğrenci ad soyad, öğrenci sayısı kolonları ile bulunuz.)
select ogrenci.ogrenci_no,concat(ogrenci.ad," ",ogrenci.soyad),count(notlar.ders_kodu) as "ders sayısı"
from ogrenci,notlar
where ogrenci.ogrenci_no=notlar.ogrenci_no
group by ogrenci.ogrenci_no;
--YBS2012 dersini alan öğrencileri sorgulayınız.
select *
from ogrenci,notlar
where ogrenci.ogrenci_no=notlar.ogrenci_no and notlar.ders_kodu="ybs2012";
--Her hocanın girdikleri dersleri sayınız. Hoca isimlerine göre artan sırada sıralayınız.select concat(hoca.hoca_ad," ",hoca.hoca_soyad),count(ders.ders_kodu) as ders_sayisi
from ders,hoca
where ders.hoca_id=hoca.hoca_id
group by hoca.hoca_id
order by ders_sayisi asc;
--Hocaların derslerini sorgulayınız. Hoca isimlerine göre artan sırada sıralayınız. Hocaların ad soyad tek hücrede görünsün
select CONCAT(hoca.hoca_ad," ",hoca.hoca_soyad),ders.ders_adi
from hoca,ders
where ders.hoca_id=hoca.hoca_id
order by hoca_ad asc;
--En genç öğrenciyi bulunuz
SELECT *
FROM ogrenci
WHERE ogrenci.dogum_tarihi=(SELECT MAX(ogrenci.dogum_tarihi) FROM ogrenci);
SELECT *
FROM ogrenci
ORDER BY dogum_tarihi DESC
LIMIT 1;
