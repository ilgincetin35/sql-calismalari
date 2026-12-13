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
