select now();
select CURRENT_TIMESTAMP;
select DAYNAME(now());
set lc_time_names="tr_TR";
select dayname(now());
--Personel tablosundaki tüm personelin yaşını hesaplayınız.
-- datediff burda olmaz çünkü sadece gün cinsinden döndürür
select personel.ad,(extract(year from now()))-extract(year from personel.dogum_tarihi)
from personel;
--3. Personelin ortalama yaşını tam sayı olarak hesaplayınız.
SELECT ROUND(AVG((EXTRACT(YEAR FROM now())-EXTRACT(YEAR FROM
personel.dogum_tarihi))))
FROM personel;
--Her birimdeki personel ortalama yaşını birim adı ile birlikte sorgulayınız.
SELECT birim.birim_ad, ROUND(AVG((EXTRACT(YEAR FROM now())-
EXTRACT(YEAR FROM personel.dogum_tarihi))))
FROM personel, birim
WHERE personel.birim_kodu=birim.birim_kodu
GROUP BY birim.birim_kodu;
--Her meslekteki personel ortalama yaşını meslek adı ile birlikte sorgulayınız.
select meslekler.meslek_ad,round(avg((extract(year from now()))-extract(year from personel.dogum_tarihi)))
from personel,meslekler
where personel.meslek_kodu=meslekler.meslek_kodu
group by meslekler.meslek_kodu;
--Orhan Duru’nun yaşını bulunuz.
select personel.ad,EXTRACT(year from now())-extract(year from personel.dogum_tarihi) as yas
from personel
where personel.ad="orhan" and personel.soyad="duru";
--Ali Sümbül’ün yaşını bulunuz.
select extract(year from now())-extract(year from personel.dogum_tarihi)
from personel
where personel.ad="ali" and personel.soyad="sümbül";
-- Ali Sümbül ile Orhan Duru yaş farkını bulunuz.
select
  (select extract(year from now()) - extract(year from personel.dogum_tarihi)
   from personel
   where personel.ad = "Ali" and personel.soyad = "Sümbül")
  -
  (select extract(year from now()) - extract(year from personel.dogum_tarihi)
   from personel
   where personel.ad = "Orhan" and personel.soyad = "Duru")
as yas_farki;
--En genç personel kaç yaşındadır?
select min(extract(year from now())-extract(year from personel.dogum_tarihi))
from personel;
--En yaşlı personel ile en geç personelin arasındaki yaş farkını bulunuz.
select((select max(extract(year from now())-extract(year from personel.dogum_tarihi))
from personel)-(select min(extract(year from now())-extract(year from personel.dogum_tarihi))
from personel));
--Muhasebe birimindeki personeli ve yaşını sorgulayınız.
select concat(personel.ad," ",personel.soyad),extract(year from now())-extract(year from personel.dogum_tarihi)
from personel,birim
where personel.birim_kodu=birim.birim_kodu and birim_ad="muhasebe";
--Mesleği muhasebeci olanpersoneli ve yaşını sorgulayınız.
select personel.ad,extract(year from now())-extract(year from personel.dogum_tarihi)
from personel,meslekler
where personel.meslek_kodu=meslekler.meslek_kodu and meslek_ad="muhasebeci";
--14,15,16,17.soru ve alter falan var diğer sorularda

