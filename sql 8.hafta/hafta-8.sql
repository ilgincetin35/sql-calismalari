-- Active: 1796565495272@@localhost@8889@sinema
-- Tüm filmleri sorgulayınız.
select *
from filmler;
-- Tüm oyuncuları sorgulayınız.
select *
from oyuncular;
-- Filmler tablosunu tarih, ad ve IMDB puanları sırası ile listeleyiniz.
select Tarih,Ad,IMDB_Puan
from filmler;
-- Oyuncular tablosunu soyad ve ad kolon sırası ile listeleyiniz.
select soyad,ad
from oyuncular;
-- CONCAT
-- farklı sütunların verilerini tek cümlede sunar
select CONCAT(oyuncular.`Ad`," ",oyuncular.`Soyad`)
from oyuncular;
select CONCAT(oyuncular.`Ad`," ",oyuncular.`Soyad`) as oyuncu_bilgisi
from oyuncular;
-- Filmler ve türler tablolarından film adları ve tür adlarını isteyelim.
select filmler.Ad as film_adi,turler.Ad as tur_adi
from filmler,turler,film_tur
where filmler.`Film_ID`=film_tur.`Film_ID` and turler.`Tur_ID`=film_tur.`Tur_ID`;
-- Tüm oyuncuların ad ve soyadını oynadıkları film adları ile sorgulayınız.
select concat(oyuncular.`Ad`," ",oyuncular.`Soyad`) as oyuncu_ad_soyad,filmler.`Ad` as film_adi
from oyuncular,filmler,oyuncu_film
where oyuncu_film.`Oyuncu_ID`=oyuncular.`Oyuncu_ID` and oyuncu_film.`Film_ID`=filmler.`Film_ID`;
-- Veritabanındaki tüm verileri sorgulayınız.
select *
from film_tur,filmler,oyuncular,oyuncu_film,turler
where (film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID`) and (oyuncular.`Oyuncu_ID`=oyuncu_film.`Oyuncu_ID` and oyuncu_film.`Film_ID`=filmler.`Film_ID`);
-- Tüm oyuncuların ad soyadını tek bir sütunda ve sütun adı "oyuncu_ad_soyad" olacak şekilde yazınız
select concat(oyuncular.`Ad`," ",oyuncular.`Soyad`) as oyuncu_ad_soyad
from oyuncular;
-- IMDB puanına göre artan sırada filmlerin tüm verilerini sıralayınız.
select *
from filmler
order by filmler.`IMDB_Puan` ASC;
-- IMDB puanına göre azalan sırada filmlerin tüm verilerini sıralayınız.
select *
from filmler
order by `IMDB_Puan` desc;
-- Oyuncuların tüm verilerini önce oyuncu adı sonra soyadı A'dan Z'ye olacak şekilde
select *
from oyuncular
order by oyuncular.`Ad`,oyuncular.`Soyad` asc;
-- NOTE: asc A'dan Z'ye sıralar
-- IMDB puanı 8'den büyük olan filmlerin filmler tablosundaki bilgilerini sorgulayınız.
select *
from filmler
where `IMDB_Puan`>8;
-- IMDB puanı 8'den büyük ve 2010 yılından sonra yapılan filmlerin adlarını, puanlarını ve tarihini sorgulayınız.
select filmler.`Ad`,filmler.`IMDB_Puan`,filmler.`Tarih`
from filmler
where `IMDB_Puan`>8 and filmler.`Tarih`>2010;
-- Ad soyadı Tom Hanks olan oyuncunun adı, soyadı, oynadığı filmlerin adı, tarihi, IMDB puanı ve film türlerini sorgulayınız.
select oyuncular.`Ad` as oyuncu_adi,oyuncular.`Soyad`,filmler.`Ad` as film_adi,filmler.`Tarih`,filmler.`IMDB_Puan`,turler.`Ad` as tur_adi
from filmler,oyuncular,oyuncu_film,turler,film_tur
where filmler.`Film_ID`=oyuncu_film.`Film_ID` and oyuncu_film.`Oyuncu_ID`=oyuncular.`Oyuncu_ID` and oyuncular.`Ad`="Tom" and oyuncular.`Soyad`="Hanks" and turler.`Tur_ID`=film_tur.`Tur_ID` and film_tur.`Film_ID`=filmler.`Film_ID`;
-- Tür adı Dram veya Komedi olan türleri seçiniz.
select *
from turler
where turler.`Ad`="Dram" or turler.`Ad`="komedi";
-- 2.yöntem
select *
from turler
where turler.`Ad` in("Dram","komedi");
-- Türü dram (olmayan) dışındaki tüm türleri seçiniz.
select turler.`Ad`
from turler
where turler.`Ad`!="Dram";
select turler.`Ad`
from turler
where not turler.`Ad`="dram";
select turler.`Ad`
from turler
where turler.`Ad` not in ("dram");
select turler.`Ad`
from turler
where turler.`Ad`<>"dram";
-- Türü dram veya komedi olan filmlerin adını ve tür adını sorgulayınız.
select filmler.`Ad` as film_adi ,turler.`Ad` as tur_adi
from turler,filmler,film_tur
where turler.`Tur_ID`=film_tur.`Tur_ID` and film_tur.`Film_ID`=filmler.`Film_ID` and turler.`Ad` in("dram","komedi");
-- Adı C ile başlayan oyuncuları bulunuz.
select *
from oyuncular
where oyuncular.`Ad` like "c%";
-- Adı C ile başlayan oyuncuları soyadına göre sıralayınız.
select *
from oyuncular
where oyuncular.`Ad` like "c%"
order by oyuncular.`Soyad`;
-- Film adı içinde 'ol' ifadesi geçen filmlerin film adı, IMDB puanı ve tür adını sorgulayınız. sorgu sonucu IMDB puana göre azalan sırada sıralansın.
select filmler.`Ad` as film_adi ,filmler.`IMDB_Puan`,turler.`Ad` as tur_adi
from filmler,turler,film_tur
where filmler.`Ad` like "%ol%" and film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID`
order by `IMDB_Puan` desc;
-- tür adı içinde 'om' ifadesi geçen türlerin tür adını sorgulayınız
select turler.`Ad`
from turler
where turler.`Ad` like "%om%";
-- Yapım yılı 1990 ile 2000 yılı arasında olan film ad, tarih ve IMDB puanını sorgulayınız, tarihe göre en eskiden en yeniye sıralayınız.
select filmler.`Ad`,filmler.`Tarih`,filmler.`IMDB_Puan`
from filmler
where filmler.`Tarih` between 1990 and 2000 -- 1990 ve 2000 dahil
order by filmler.`Tarih` asc;
-- Oyuncu adı C ile M arasında başlayan oyuncuların adını ve soyadını sorgulayınız. Önce oyuncu adına göre sonra oyuncu soyadına göre sıralayınız.
select oyuncular.`Ad`,oyuncular.`Soyad`
from oyuncular
where substr(oyuncular.`Ad`,1,1) between "c" and "m" -- adın sadece ilk harfine bakıyoruz, böylece M ile başlayanlar da geliyor
order by oyuncular.`Ad`,oyuncular.`Soyad`;
-- NOTE: bu önemli güzel soruymuş (üsttekinden bahsediyorum)
-- NOTE: between "c%" and "m%" yazınca M ile başlayanlar GELMİYOR, çünkü % burada joker değil, düz karakter
--       ("Mehmet" > "m%" olduğu için aralığın dışında kalıyor). O yüzden ilk harfi substr ile alıp karşılaştırıyoruz.
-- Oyuncu adı C ve M arasında olmayan oyuncuları sorgulayınız. Önce oyuncu adına göre sonra oyuncu soyadına göre sıralayınız.
select *
from oyuncular
where substr(oyuncular.`Ad`,1,1) not between "c" and "m"
order by oyuncular.`Ad`,oyuncular.`Soyad`;
-- !!!!!!! Türü dram, komedi ve gerilim olan filmleri sorgulayınız. Tür adı ve film adına göre sıralayınız.
select filmler.`Ad` as film_adi,turler.`Ad` as tur_adi
from filmler,film_tur,turler
where film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID` and turler.`Ad` in("dram","komedi","gerilim")
order by turler.`Ad`,filmler.`Ad`;
-- 29. 1994 veya 2004 yılında yapılan filmleri sorgulayınız.
select *
from filmler
where filmler.`Tarih`=1994 or filmler.`Tarih`=2004;
-- 2.yöntem
SELECT filmler.Ad, filmler.Tarih, filmler.IMDB_Puan
FROM filmler
WHERE filmler.Tarih IN (1994,2004);
-- 30. En yüksek IMDB puanını sorgulayınız.
select MAX(filmler.`IMDB_Puan`)
from filmler;
-- En yeni filmin tarihini sorgulayınız.
select max(filmler.`Tarih`)
from filmler;
-- 34. En eski ve en yeni filmin tarihini sorgulayınız.
select max(filmler.`Tarih`) as "en yeni film tarihi",min(filmler.`Tarih`) as "en eski film tarihi"
from filmler;
-- 35. En düşük puana sahip filmlerin bilgilerini sorgulayınız.
select *
from filmler
where filmler.`IMDB_Puan`=(select min(filmler.`IMDB_Puan`) from filmler);
-- En yüksek puana sahip filmlerin bilgilerini sorgulayınız.
select *
from filmler
where filmler.`IMDB_Puan`=(select max(filmler.`IMDB_Puan`) from filmler);
-- En yeni tarihli filmleri sorgulayınız.
select *
from filmler
where filmler.`Tarih`=(select max(filmler.`Tarih`) as en_yeni_film from filmler);
-- En yeni tarihli film(ler)de kaçar oyuncu oynamıştır sorgulayınız. 
-- Oyuncu sayısına göre artan sırada sorgulayınız. 
-- (film adı, tarihi ve oyuncu sayısı sorgulansın.) BU SORUDA ZORLANDIM.
select count(oyuncular.`Oyuncu_ID`) as oyuncu_sayisi,filmler.`Ad`,filmler.`Tarih`
from filmler,oyuncular,oyuncu_film
where filmler.`Tarih`=(select max(filmler.`Tarih`) from filmler) and oyuncular.`Oyuncu_ID`=oyuncu_film.`Oyuncu_ID` and oyuncu_film.`Film_ID`=filmler.`Film_ID`
group by filmler.`Film_ID`
order by oyuncu_sayisi ;
-- Tom Hanks’in oynadığı filmlerden en yeni tarihli olan filmi ve film bilgilerini sorgulayınız.!
select filmler.`Ad`, filmler.`IMDB_Puan`, filmler.`Tarih`
from filmler, oyuncular, oyuncu_film
where filmler.`Film_ID` = oyuncu_film.`Film_ID`
  and oyuncu_film.`Oyuncu_ID` = oyuncular.`Oyuncu_ID`
  and oyuncular.`Ad` = "Tom" and oyuncular.`Soyad` = "Hanks"
  and filmler.`Tarih` = (
      select max(filmler.`Tarih`)
      from filmler, oyuncular, oyuncu_film
      where filmler.`Film_ID` = oyuncu_film.`Film_ID`
        and oyuncu_film.`Oyuncu_ID` = oyuncular.`Oyuncu_ID`
        and oyuncular.`Ad` = "Tom" and oyuncular.`Soyad` = "Hanks"
  );
-- Ortalama IMDB puanı nedir?
select avg(filmler.`IMDB_Puan`)
from filmler;
-- . Ortalama IMDB puanını tam sayı olarak bulunuz.
select round(avg(filmler.`IMDB_Puan`))
from filmler;
-- Ortalama IMDB puanını virgülden sonra 1 hane olacak şekilde bulunuz.
select round(avg(filmler.`IMDB_Puan`),1)
from filmler;
-- Ortalama IMDB puanın altında olan filmleri sorgulayınız, IMDB puanlarına göre azalan sırada listeleyiniz.
select *
from filmler
where filmler.`IMDB_Puan`<(select avg(filmler.`IMDB_Puan`) from filmler)
order by filmler.`IMDB_Puan` desc ;
-- Ortalama IMDB puanın üstünde olan filmleri sorgulayınız, IMDB puanlarına göre artan sırada listeleyiniz.
select *
from filmler
where filmler.`IMDB_Puan`>(select avg(filmler.`IMDB_Puan`) from filmler)
order by `IMDB_Puan` asc;
-- Ortalama IMDB puanın üstünde olan filmlerin adını, IMDB puanı ve tür adını sorgulayınız, IMDB puanlarına göre artan sırada listeleyiniz.
select filmler.`Ad`,filmler.`IMDB_Puan`,turler.`Ad`
from filmler,film_tur,turler
where filmler.`IMDB_Puan`>(select avg(filmler.`IMDB_Puan`) from filmler) and film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID`
order by `IMDB_Puan` asc;
-- Oyuncu tablosundaki oyuncu sayısını bulunuz.
select count(oyuncular.`Oyuncu_ID`)
from oyuncular;
-- . 2010dan sonra yapılan film sayısını bulunuz.
select count(filmler.`Film_ID`)
from filmler
where filmler.`Tarih`>2010;
-- 2010 yılından sonra yapılan filmlerin ortalama puanını bulunuz. (virgülden sonra 2 haneli olarak ortalamayı hesaplayınız.)
select round(avg(filmler.`IMDB_Puan`),2)
from filmler
where filmler.`Tarih`>2010;
-- Tom Hanksin oynadığı film sayısını bulunuz.
select count(filmler.`Film_ID`)
from filmler,oyuncular,oyuncu_film
where filmler.`Film_ID`=oyuncu_film.`Film_ID` and oyuncu_film.`Oyuncu_ID`=oyuncular.`Oyuncu_ID` and oyuncular.`Ad`="Tom" and oyuncular.`Soyad`="hanks";
-- Dram türü filmlerinin ortalama puanını bulunuz. (virgülden sonra 1 hane olsun.)
select round(avg(filmler.`IMDB_Puan`),1)
from film_tur,filmler,turler
where film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID` and turler.`Ad`="Dram";
-- Tom Hanks’in oynadığı filmlerin ortalama IMDB puanlarını sorgulayınız. (virgülden sonra 2 hane olsun.)
select round(avg(filmler.`IMDB_Puan`),2)
from filmler,oyuncu_film,oyuncular
where filmler.`Film_ID`=oyuncu_film.`Film_ID` and oyuncular.`Oyuncu_ID`=oyuncu_film.`Oyuncu_ID` and oyuncular.`Ad`="Tom" and oyuncular.`Soyad`="hanks";
-- Adı C harfi ile başlayan oyuncu sayısını bulunuz
select count(oyuncular.`Oyuncu_ID`)
from oyuncular
where oyuncular.`Ad` like "c%";
-- 1990 ile 2000 yılı arasındaki film sayısını bulunuz.
select count(filmler.`Film_ID`)
from filmler
where filmler.`Tarih` between 1990 and 2000;
-- 1990 ile 2000 yılı arasındaki filmlerin ortalama IMDB puanını virgülden sonra 2 haneli olacak şekilde bulunuz.
select round(avg(filmler.`IMDB_Puan`),2)
from filmler
where filmler.`Tarih` between 1990 and 2000;
-- Dram türündeki IMDB puanı 8’den yukarı olan filmlerin film adı, tarihi, IMDB puanını sorgulayınız. Sorgu sonucu IMDB puana göre azalan sırada sıralansın.
select filmler.`Ad`,filmler.`Tarih`,filmler.`IMDB_Puan`
from film_tur,filmler,turler
where film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID` and turler.`Ad`="Dram" and filmler.`IMDB_Puan`>8
order by filmler.`IMDB_Puan` desc;
-- 56. Bilgi Kurgu türünden kaç tane film bulunmaktadır?
select count(filmler.`Film_ID`)
from film_tur,filmler,turler
where film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID` and turler.`Ad`="bilim kurgu" ;
-- 57. IMDB puanı 7’nin altında veya 9’un üstünde olan filmlerin filmlerin film adı, tarihi, IMDB puanını tür adını sorgulayınız. Sorgu sonucu IMDB puana göre artan ve tarihe göre artan sırada sıralansın.
select filmler.`Ad`,filmler.`Tarih`,filmler.`IMDB_Puan`,turler.`Ad`
from film_tur,filmler,turler
where film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID` and (filmler.`IMDB_Puan`<7 or filmler.`IMDB_Puan`>9)
order by filmler.`IMDB_Puan` asc,filmler.`Tarih` asc;
-- 58. 1994 veya 2004 yılında yapılan filmlerin film ve tür bilgilerini sorgulayınız. Öncelikle tarihe göre artan sonra da aynı tarihteki filmler için IMDB puanına göre artan sırada sıralayınız
select filmler.Ad AS film_isim, filmler.Tarih, filmler.IMDB_Puan, turler.Ad AS tur_isim
from filmler,turler,film_tur
where film_tur.`Film_ID`=filmler.`Film_ID` and turler.`Tur_ID`=film_tur.`Tur_ID` and (filmler.`Tarih`=1994 or filmler.`Tarih`=2004)
order by filmler.`Tarih` asc,filmler.`IMDB_Puan` asc;
-- 59. Film adı içinde ‘e’ harfi bulunan 2000 yılından önce yapılmış ve filmlerin IMDB puanı 7’den küçük olan filmlerin film ve tür bilgilerini sorgulayınız.
select filmler.`Ad`,filmler.`Film_ID`,filmler.`IMDB_Puan`,filmler.`Tarih`,turler.`Ad`
from filmler,turler,film_tur
where filmler.`Ad` like "%e%" and filmler.`Tarih`<2000 and filmler.`IMDB_Puan`<7 and film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID`;
-- 2000 yılından sonra yapılan ve IMDB puanı 7’nin altında olan kaç tane film bulunmaktadır?
select count(filmler.`Film_ID`)
from filmler
where filmler.`Tarih`>2000 and filmler.`IMDB_Puan`<7;
-- 61. Oyunculardan adı ‘e’ ile biten oyuncuların ad soyad bilgilerini tek hücrede görünecek şekilde sorgulayınız. Oyuncu adına göre artan sırada sıralayınız.
select concat(oyuncular.`Ad`," ",oyuncular.`Soyad`)
from oyuncular
where oyuncular.`Ad` like "%e" 
order by oyuncular.`Ad`asc;
-- 62. Oyunculardan adı ‘e’ ile biten kaç tane oyuncu bulunmaktadır?
select count(oyuncular.`Oyuncu_ID`)
from oyuncular
where oyuncular.`Ad` like "%e";
-- Bilim Kurgu türü filmlerde oynayan oyuncuların ad-soyad, film adı ve tür adını sorgulayınız. Filmlerin adına göre artan sırada sıralayınız.
select concat(oyuncular.`Ad`," ",oyuncular.`Soyad`),filmler.`Ad`,turler.`Ad`
from filmler,oyuncu_film,oyuncular,film_tur,turler
where filmler.`Film_ID`=oyuncu_film.`Film_ID` and oyuncu_film.`Oyuncu_ID`=oyuncular.`Oyuncu_ID` and film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID` and turler.`Ad`="bilim kurgu"
order by filmler.`Ad`;
-- Tom Hanks’in oynadığı film sayısını bulunuz.
select count(filmler.`Film_ID`)
from filmler,oyuncular,oyuncu_film
where filmler.`Film_ID`=oyuncu_film.`Film_ID` and oyuncular.`Oyuncu_ID`=oyuncu_film.`Oyuncu_ID` and oyuncular.`Ad`="tom" and oyuncular.`Soyad`="hanks";
-- Bilim Kurgu filmlerinin IMDB ortalamasını virgülden sonra 1 hane olacak şekilde bulunuz
select round(avg(filmler.`IMDB_Puan`),1)
from filmler,film_tur,turler
where film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID` and turler.`Ad`="bilim kurgu";
-- Tom Hanks’in oynadığı filmlerin IMDB ortalamasını virgülden sonra 2 hane olacak şekilde bulunuz.
select round(avg(filmler.`IMDB_Puan`),2)
from filmler,oyuncular,oyuncu_film
where filmler.`Film_ID`=oyuncu_film.`Film_ID` and oyuncular.`Oyuncu_ID`=oyuncu_film.`Oyuncu_ID` and oyuncular.`Ad`="tom" and oyuncular.`Soyad`="hanks";
-- 67. Dram türündeki en güncel film hangi yılda yapılmıştır?
select max(filmler.`Tarih`)
from filmler,film_tur,turler
where film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID` and turler.`Ad`="dram";
-- !69. Dram türündeki en güncel ve en eski film arasındaki yıl farkı kaç yıldır?
select((select max(filmler.`Tarih`) as en_yeni
from filmler,film_tur,turler
where film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID` and turler.`Ad`="dram")-(select min(filmler.`Tarih`) as en_eski
from filmler,film_tur,turler
where film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID` and turler.`Ad`="dram"
));
-- !!70. Her türde kaç oyuncu bulunmaktadır?
select turler.`Ad`,count(distinct oyuncular.`Oyuncu_ID`) as oyuncu_sayisi
from filmler,film_tur,oyuncular,oyuncu_film,turler
where filmler.`Film_ID`=film_tur.`Film_ID` and turler.`Tur_ID`=film_tur.`Tur_ID` and oyuncu_film.`Film_ID`=filmler.`Film_ID` and oyuncu_film.`Oyuncu_ID`=oyuncular.`Oyuncu_ID`
group by turler.`Tur_ID`
order by oyuncu_sayisi;
-- 71. Her oyuncu kaç filmde oynamıştır?
select  concat(oyuncular.`Ad`," ",oyuncular.`Soyad`),count(filmler.`Film_ID`) as oynadigi_film_sayisi
from filmler,oyuncular,oyuncu_film
where filmler.`Film_ID`=oyuncu_film.`Film_ID` and oyuncu_film.`Oyuncu_ID`=oyuncular.`Oyuncu_ID`
group by oyuncular.`Oyuncu_ID`
order by oynadigi_film_sayisi desc;
-- 72. Her türdeki ortalama IMDB puanını virgülden sonra 1 hane olacak şekilde hesaplayınız ve ortalama puana göre artan şekilde sıralayınız.
select turler.`Ad`,round(avg(filmler.`IMDB_Puan`),1) as puan
from filmler,turler,film_tur
where film_tur.`Film_ID`=filmler.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID`
group by turler.`Tur_ID`
order by puan;
-- 73. Filmler tablosundaki yıllara göre her yıl kaç film yapıldığını sorgulayınız. En eskiden güncel tarihe göre sıralayınız.
select filmler.`Tarih`,count(filmler.`Film_ID`)
from filmler
group by filmler.`Tarih`
order by filmler.`Tarih`;
-- Filmler tablosundaki yıllara göre her yılda oynayan oyuncu sayısını sorgulayınız. Oyuncu sayısına göre azalan şekilde sıralayınız.
select filmler.`Tarih`,count(oyuncular.`Oyuncu_ID`) as sayi
from filmler,oyuncular,oyuncu_film
where filmler.`Film_ID`=oyuncu_film.`Film_ID` and oyuncu_film.`Oyuncu_ID`=oyuncular.`Oyuncu_ID`
group by filmler.`Tarih`
order by sayi desc;
-- !!!!Her oyuncunun oynadığı tür sayısını bulunuz.
select CONCAT(oyuncular.`Ad`," ",oyuncular.`Soyad`)oyuncu,count(distinct(turler.`Tur_ID`))as sayi
from oyuncular,oyuncu_film,filmler,film_tur,turler
where oyuncular.`Oyuncu_ID`=oyuncu_film.`Oyuncu_ID` and oyuncu_film.`Film_ID`=filmler.`Film_ID` and filmler.`Film_ID`=film_tur.`Film_ID` and film_tur.`Tur_ID`=turler.`Tur_ID`
group by oyuncular.`Oyuncu_ID`
order by sayi;
-- distinct kullandık çünkü Örneğin Tom Hanks hem dram hem de romantik tür filmlerde oynayan bir oyuncudur. Eğer distinct kullanmadan sorgu yaparsanız tüm dram filmlerini tek tek sayar ve fazladan sonuç çıkartmanıza neden olur
