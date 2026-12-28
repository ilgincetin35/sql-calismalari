--donanım dersindeki en düşük vize notu
select vize
from ders,notlar
where ders.ders_kodu=notlar.ders_kodu and ders.ders_adi like "%donanım%" and notlar.vize=(select min(notlar.vize)
from notlar,ders where ders.ders_kodu=notlar.ders_kodu and ders.ders_adi like "%donanım%")
-- alter table=tabloda değişiklik yapılacak demek 
--alter table ogrenci drop yil 
--DDL VE DML KOMUTLARI

