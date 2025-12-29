select SUM(sut_lt) as explr
from alinan_sut 
where (tarih between '2014-04-01' and '2014-04-30') and (musteri_kodu=203)


select sut_id, musteri_kodu, sut_fiyat, sut_lt,sut_tutar,tarih
from alinan_sut
where (sut_tutar >= 9)


select musteri_kodu, sum(sut_lt) 
from alinan_sut 
group by musteri_kodu
order by sum(sut_lt) desc

select musteri_kodu, musteri_adi + '' + musteri_soyadi, sum(sut_lt) 
from alinan_sut
inner join musteri on alinan_sut.musteri_kodu = musteri.musteri_kodu;






select alinan_sut.musteri_kodu, sut_lt,musteri.musteri_adi, musteri.musteri_soyadi
from alinan_sut
inner join musteri on alinan_sut.musteri_kodu = musteri.musteri_kodu

create procedure bring_annually2
(@date1 date,
@date2 date)
as 
begin
select sum(sut_lt)
from alinan_sut
where tarih between @date1 and @date2
end

exec bring_annually2

--MEHMET TAHA ATAHANLI







