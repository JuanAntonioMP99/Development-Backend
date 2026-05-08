select * from libro;

select l.nombre as libro, a.nombre as autor from
libro as l left join
autor as a on l.autorId=a.autorId;

select * from autor where autorId=1;
select * from libro where libroId=4;

update libro
set nombre='El amor en tiempos de colera', autorId=1
where libroId=4;

update libro 
set nombre='Diez años de soledad', autorId=1
where libroId=1;

update autor 
set nombre='Gabriel G. Marquez'
where autorId=1;

select * from autor; 
delete from autor where autorId=2;
delete from libro where libroId=2;
