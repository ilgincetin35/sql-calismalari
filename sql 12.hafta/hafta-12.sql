--her bölümde kaç çalışan var
select bolum.bolum_ad,count(calisan.calisan_id) as calisan_sayisi
from calisan,bolum
where calisan.bolum_id=bolum.bolum_id
group by bolum.bolum_id;
--Yazılım bölümünde çalışanları sorgulayınız. (bölüm adı, çalışan ad, çalışan soyad)
select bolum.bolum_ad,calisan.calisan_ad,calisan.calisan_soyad
from calisan,bolum
where calisan.bolum_id=bolum.bolum_id and bolum.bolum_ad="yazılım";
--İnsan Kaynakları veya Yazılım bölümünde çalışanları sorgulayınız. Bölüm adına göre artan sırada sorgulayınız. (bölüm adı, çalışan ad, çalışan soyad)
select bolum.bolum_ad,calisan.calisan_ad,calisan.calisan_soyad
from calisan,bolum
where calisan.bolum_id=bolum.bolum_id and bolum.bolum_ad in ("yazılım","insan kaynakları")
order by bolum_ad;
--8. Her izin türünde kaç çalışanın izin aldığını sorgulayınız. (izin türü, çalışan sayısı)
select izin_tur.izin_tur_ad,count(calisan.calisan_id)
from calisan,izinler,izin_tur
where calisan.calisan_id=izinler.calisan_id and izinler.izin_tur_id=izin_tur.izin_tur_id
group by izinler.izin_tur_id;
--9. Raporlu olan çalışanları sorgulayınız
select *
from calisan,izinler,izin_tur
where calisan.calisan_id=izinler.calisan_id and izinler.izin_tur_id=izin_tur.izin_tur_id and izin_tur.izin_tur_ad="raporlu";
--10. Yıllık izin kullanan çalışanların toplam çalışanlar içindeki payını yüzdelik olarak ve virgülden sonra tek hane olacak şekilde hesaplayınız.
select round(((select count(calisan.calisan_id)
from calisan,izinler,izin_tur
where calisan.calisan_id=izinler.calisan_id and izinler.izin_tur_id=izin_tur.izin_tur_id and izin_tur.izin_tur_ad="yıllık izin")/(select count(calisan.calisan_id) 
from calisan))*100,1);
--11. İzin kullanmayan personeli sorgulayınız.
select * 
from calisan
where calisan.calisan_id not in (select calisan.calisan_id
from calisan,izinler
where calisan.calisan_id=izinler.calisan_id );
--12. En genç çalışanın doğum tarihini sorgulayınız.
select calisan.dogum_tarihi
from calisan
where calisan.dogum_tarihi=(select max(calisan.dogum_tarihi)
from calisan);
--En genç çalışan bilgisini sorgulayınız
select *
from calisan
where calisan.dogum_tarihi=(select max(calisan.dogum_tarihi)
from calisan);
--14. İşe en son alım yapılan tarihi sorgulayınız.
select max(calisan.ise_giris_tarihi)
from calisan;
--15. İşe en son alım yapılan çalışanı sorgulayınız.
select *
from calisan
where calisan.ise_giris_tarihi=(select max(calisan.ise_giris_tarihi)
from calisan);
--!! Her bölümdeki en yaşlı çalışanı bulunuz.
--Her bölümdeki en genç çalışanı bulunuz.
select *
from calisan
where calisan.dogum_tarihi in (select max(calisan.dogum_tarihi)
from calisan,bolum
where calisan.bolum_id=bolum.bolum_id
group by bolum.bolum_id
);
--18. Tuna Kaya hangi bölümde çalışmaktadır?
select bolum.bolum_ad
from calisan,bolum
where bolum.bolum_id=calisan.bolum_id and calisan.calisan_ad="tuna" and calisan.calisan_soyad="kaya";
--19. Adı A harfi ile başlayan çalışanları sorgulayınız.
select *
from calisan
where calisan.calisan_ad like "a%";
--20. Adı A harfi ile başlayan kaç çalışan bulunmaktadır?
select count(*)
from calisan
where calisan.calisan_ad like "a%";
--21. Adı A harfi ile başlayan çalışan sayısının toplam çalışan sayısı içindeki oranını yüzdelik olarak ve tam sayı olacak şekilde hesaplayınız.
select round((select count(*)
from calisan
where calisan.calisan_ad like "a%")/(select count(calisan.calisan_id)
from calisan)*100);
--22. 21. yüzyılda doğan çalışanları sorgulayınız.
select *
from calisan 
where extract( year from calisan.dogum_tarihi)>2000;
select *
from calisan
where SUBSTRING(calisan.dogum_tarihi,1,2)="20";
--23. 20. yüzyılda doğan çalışanları sorgulayınız.
select *
from calisan
where extract(year from calisan.dogum_tarihi)<2000;
--24. 21. yüzyılda doğan çalışan sayısını sorgulayınız.
select count(calisan.calisan_id)
from calisan
where extract(year from calisan.dogum_tarihi)>1999;
--25. 20. yüzyılda doğan çalışan sayısını sorgulayınız.
select count(calisan.calisan_id)
from calisan
where extract(year from calisan.dogum_tarihi) between 1900 and 1999;
--20 ve 21 yüzyıllarda doğan çalışanların toplam çalışan sayıları içindeki yüzdelik oranlarını bulunuz.
select round((select count(calisan.calisan_id)
from calisan
where extract(year from calisan.dogum_tarihi)<=1999)/(select count(calisan.calisan_id)
from calisan )*100);
select round((select count(calisan.calisan_id)
from calisan
where extract(year from calisan.dogum_tarihi)>=2000)/(select count(calisan.calisan_id)
from calisan 
)*100);
--!!!27. 20-25 yaş aralığında olan çalışanları sorgulayınız.
--Teknik Servis bölümde çalışanları sorgulayınız
select *
from calisan,bolum
where calisan.bolum_id=bolum.bolum_id and bolum.bolum_ad="teknik servis";
--Teknik Servis bölümdeki ortalama yaş nedir? Tam sayı olarak bulunuz.
select round(avg(extract(year from now())-extract(year from calisan.dogum_tarihi))),bolum.bolum_ad
from calisan,bolum
where calisan.bolum_id=bolum.bolum_id and bolum.bolum_ad="teknik servis";
--2023 yılında izin kullanan çalışan sayısını bulunuz.
select count(calisan.calisan_id)
from calisan,izinler
where calisan.calisan_id=izinler.calisan_id and extract(year from izinler.izin_baslangic)=2023;
--Her yıl kaç çalışan izin kullanmış sorgulayınız.
select count(calisan.calisan_id),extract(year from izinler.izin_baslangic)
from calisan,izinler
where izinler.calisan_id=calisan.calisan_id
group by extract(year from izinler.izin_baslangic);
-- 2025 yılında kullanılan izin türlerini ve sayılarını sorgulayınız.
select count(*),izin_tur.izin_tur_ad
from izinler,izin_tur
where izinler.izin_tur_id=izin_tur.izin_tur_id and extract(year from izinler.izin_baslangic)=2025
group by izinler.izin_tur_id;
-- 2025 yılında kullanılan izin türlerini ve sayılarını yüzdelik oransal olarak sorgulayınız.
select izin_tur.izin_tur_ad,round(count(*)/(select count(*) from izin_tur,izinler where izinler.izin_tur_id=izin_tur.izin_tur_id and extract(year from izinler.izin_baslangic)=2025)*100) as oran
from izinler,izin_tur
where izinler.izin_tur_id=izin_tur.izin_tur_id and extract(year from izinler.izin_baslangic)=2025
group by izinler.izin_tur_id;
--34.!! Derin Yılmaz’ın kullandığı izin gün sayısını bulunuz.
--35. Her ay kaç çalışan izin kullanmış sorgulayınız.
select extract(month from izinler.izin_baslangic) as ay,count(calisan.calisan_id)
from calisan,izinler
where calisan.calisan_id=izinler.calisan_id
group by extract(month from izinler.izin_baslangic);


