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
--En yaşlı öğrenciyi bulunuz.
select *
from ogrenci
where ogrenci.dogum_tarihi=(select min(ogrenci.dogum_tarihi)
from ogrenci);
select *
from ogrenci
order by dogum_tarihi
limit 1;
--Damla Yılmaz isimli öğrencinin doğum tarihini bulunuz.
select ogrenci.dogum_tarihi
from ogrenci
where ogrenci.ad="damla" and ogrenci.soyad="yılmaz";
--Mehmet Deniz isimli öğrencinin doğum tarihini bulunuz.
select ogrenci.dogum_tarihi
from ogrenci
where ogrenci.ad="mehmet" and ogrenci.soyad="deniz";
--Damla Yılmaz ile Mehmet Deniz’in doğum tarihi farkı kaç gündür?
select datediff((select ogrenci.dogum_tarihi
from ogrenci
where ogrenci.ad="damla" and ogrenci.soyad="yılmaz"),(select ogrenci.dogum_tarihi
from ogrenci
where ogrenci.ad="mehmet" and ogrenci.soyad="deniz"));
--!Nisan ayında doğan öğrencileri sorgulayınız.
select *
from ogrenci
where (select extract(month from dogum_tarihi))=04;
select *
from ogrenci
where ogrenci.dogum_tarihi like "_____04%"; --6 ve 7. karakterde 04 yer alsın
--!!15 Nisan’dan sonra doğan öğrencileri sorgulayınız
SELECT *
FROM ogrenci
WHERE (SELECT EXTRACT(month from dogum_tarihi))= 04
AND 15<(SELECT EXTRACT(day from dogum_tarihi));
--!soru kolay ama sorguyu soruş tarzından dolayı yapamadım!Her öğrencinin aldığı tüm derslere göre vize ve final ortalamasını hesaplayınız
select ogrenci.ogrenci_no,ogrenci.ad,ogrenci.soyad,round(avg(notlar.vize)),round(avg(notlar.final))
from ogrenci,notlar
where ogrenci.ogrenci_no=notlar.ogrenci_no
group by ogrenci.ogrenci_no;
--Öğrenci ad, soyad, aldıkları ders kodu ve adı ve dersi veren hoca ad, soyadını sorgulayınız. Sorgu sonucu öğrenci numarası ve ders koduna göre artan şekilde sıralansın.
select ogrenci.ad,ogrenci.soyad,ders.ders_kodu,ders.ders_adi,hoca.hoca_ad,hoca.hoca_soyad
from ogrenci,notlar,ders,hoca
where ogrenci.ogrenci_no=notlar.ogrenci_no and notlar.ders_kodu=ders.ders_kodu and ders.hoca_id=hoca.hoca_id
order by ogrenci.ogrenci_no,ders.ders_kodu;
--Ayşe Güzel’in aldığı dersleri ve final notlarını sorgulayınız? (öğrenci ad, soyad, final ve ders ad sorgulayınız.
select ogrenci.ad,ogrenci.soyad,notlar.final,ders.ders_adi
from ogrenci,notlar,ders
where ogrenci.ogrenci_no=notlar.ogrenci_no and notlar.ders_kodu=ders.ders_kodu and ogrenci.ad="ayşe" and ogrenci.soyad="güzel";
--Ayşe Güzel’in derslerindeki final ortalamasını tam sayı olarak bulunuz. (öğrenci ad, soyad, final notu sorgulayınız.
select round(avg(notlar.final)),ogrenci.ad,ogrenci.soyad
from ogrenci,notlar
where ogrenci.ogrenci_no=notlar.ogrenci_no and ogrenci.ad="ayşe" and ogrenci.soyad="güzel";
-- Her bir dersin vize ve final ortalamasını hesaplayınız.
select round(avg(notlar.final)) as final_ortalamasi ,round(avg(notlar.vize)) as vize_ortalamsi,notlar.ders_kodu
from notlar,ders
where notlar.ders_kodu=ders.ders_kodu
group by notlar.ders_kodu;
--Bilgisayar Donanımı dersinde vize notlarını sorgulayınız.
select notlar.vize
from ders,notlar
where ders.ders_kodu=notlar.ders_kodu and ders.ders_adi="bilgisayar donanımı";
--Bilgisayar Donanımı dersindeki en düşük vize notunu sorgulayınız.
select min(notlar.vize)
from ders,notlar
where ders.ders_kodu=notlar.ders_kodu and ders.ders_adi="bilgisayar donanımı";
--Bilgisayar Donanımı dersinde en düşük vize notunu alan öğrenciyi vize notu ile birlikte sorgulayınız.
select *
from ders,notlar,ogrenci
where ogrenci.ogrenci_no=notlar.ogrenci_no and ders.ders_kodu=notlar.ders_kodu and ders.ders_adi="bilgisayar donanımı" and notlar.vize=(SELECT min(notlar.vize) FROM notlar, ders
WHERE notlar.ders_kodu=ders.ders_kodu
AND ders.ders_adi LIKE '%Donanım%' );
--veya DİKKAT!!!! (LİMİT İLE ÇÖZÜM YAPARSANIZ SINIFTA BİRDEN FAZLA AYNI NOTU ALAN EN DÜŞÜK NOTLU ÖĞRENCİLERİ BULAMAZSINIZ.)
SELECT ders.ders_adi, notlar.vize, ogrenci.ad, ogrenci.soyad
FROM ders, notlar, ogrenci
WHERE ders.ders_kodu=notlar.ders_kodu
AND ogrenci.ogrenci_no=notlar.ogrenci_no
AND ders.ders_adi LIKE '%Donanım%'
ORDER BY notlar.vize
LIMIT 1;
--YBS 2012 dersindeki en yüksek vize notunu bulunuz.
select max(vize)
from notlar
where notlar.ders_kodu like "%ybs2012%";
--YBS 2012 dersinde en yüksek vizeyi alan öğrenci ve notunu sorgulayınız?
select concat(ogrenci.ad," ",ogrenci.soyad),notlar.vize
from notlar,ogrenci
where ogrenci.ogrenci_no=notlar.ogrenci_no and notlar.ders_kodu like "%ybs2012%" and notlar.vize=(select max(vize)
from notlar
where notlar.ders_kodu like "%ybs2012%");
--YBS2012 dersinin vize ortalamasını tam sayı olarak bulunuz.
select round(avg(vize))
from notlar
where notlar.ders_kodu like "%ybs2012%";
--Notlar tablosunda YBS2012 dersinde vize ortalamasının altındaki öğrencileri bulunuz.
select *
from notlar
where notlar.ders_kodu like "%ybs2012%" and notlar.vize<(select round(avg(vize))
from notlar
where notlar.ders_kodu like "%ybs2012%");
--Notlar tablosunda YBS2012 dersinde vize ortalamasının altındaki öğrencilerin sayısını bulunuz.
select count(notlar.ogrenci_no) as "öğrenci sayısı"
from notlar
where notlar.ders_kodu like "%ybs2012%" and notlar.vize<(select round(avg(vize))
from notlar
where notlar.ders_kodu like "%ybs2012%");
--YBS 2010 dersini alan öğrencileri, ders bilgisini ve notlarını sorgulayınız.
select *
from notlar,ogrenci,ders
where notlar.ders_kodu=ders.ders_kodu and ogrenci.ogrenci_no=notlar.ogrenci_no and notlar.ders_kodu="ybs2010";
--! YBS 2010 dersini alan en yaşlı öğrencinin öğrenci, ders bilgisini ve notlarını sorgulayınız
SELECT *
FROM ogrenci, ders, notlar
WHERE ogrenci.ogrenci_no=notlar.ogrenci_no
AND notlar.ders_kodu=ders.ders_kodu
AND ders.ders_kodu='YBS2010'
AND ogrenci.dogum_tarihi=(SELECT MIN(ogrenci.dogum_tarihi) FROM ogrenci, ders, notlar
WHERE ogrenci.ogrenci_no=notlar.ogrenci_no
AND notlar.ders_kodu=ders.ders_kodu
AND ders.ders_kodu='YBS2010');
--YBS 2010 dersinde en yüksek ve en düşük vize notu arasında kaç puan vardır?
select(select max(vize) as en_yuksek
from notlar
where notlar.ders_kodu="ybs2010"
)-(select min(vize) as en_dusuk
from notlar
where notlar.ders_kodu="ybs2010"
) as fark;
--YBS 2010 dersinde en yüksek ve en düşük vize notu arasında kaç puanı hesaplayıp …. puan ifadesi ile yazdırınız
select CONCAT((select max(vize) as en_yuksek
from notlar
where notlar.ders_kodu="ybs2010"
)-(select min(vize) as en_dusuk
from notlar
where notlar.ders_kodu="ybs2010"
)," puan") as fark;
-- Öğrenciler tablosundaki tüm öğrencilerin yaşlarını hesaplayınız. En gençten yaşlıya doğru sıralayınız. Kolon açmadan sadece yaşı hesaplayan kodu yazınız. Sonuç tek hücrede öğrenci ad soyad, yaş kolonu şeklinde yer alsın.
select extract(year from now())-extract(year from ogrenci.dogum_tarihi) as yas,ogrenci.ad,ogrenci.soyad
from ogrenci
order by yas asc;
--YBS2010 dersini alan öğrencilerin yaşını bulunuz. Kolon açmadan sadece yaşı hesaplayan kodu yazınız. Sonuç tek hücrede öğrenci ad soyad, yaş kolonu şeklinde yer alsın.
select EXTRACT(year from now())-extract(year from ogrenci.dogum_tarihi),concat(ogrenci.ad," ",ogrenci.soyad)
from notlar,ogrenci
where ogrenci.ogrenci_no=notlar.ogrenci_no and notlar.ders_kodu="ybs2010";
--YBS2010 dersini alan öğrencilerin ortalama yaşını tam sayı olarak bulunuz.
select round(avg(EXTRACT(year from now())-extract(year from ogrenci.dogum_tarihi)))
from notlar,ogrenci
where ogrenci.ogrenci_no=notlar.ogrenci_no and notlar.ders_kodu="ybs2010";
-- Öğrencilerden Ali Yılmaz’ın doğum tarihi hangi güne denk gelmektedir?
SET lc_time_names = 'tr_TR';
select DAYNAME((select  ogrenci.dogum_tarihi from ogrenci where ogrenci.ad="ali" and ogrenci.soyad="yılmaz"));
--Tüm öğrencilerin doğum tarihlerinin hangi güne denk geldiğini sorgulayınız. Öğrenci ad- soyad ve doğdukları gün bilgisini içeren kolonlar şeklinde sonucu yazdırınız.
SET lc_time_names = 'tr_TR';
select ogrenci.ad,ogrenci.soyad,dayname(dogum_tarihi)
from ogrenci
group by ogrenci.ogrenci_no;

