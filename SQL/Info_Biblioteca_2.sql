use biblioteca; 

insert into author (name) values 
('Gabriel Garcia Marquez'), 
('Isabel Allende'), 
('JK Rowlling');

insert into book (name, authorId) values 
('Cien años de soledad', 1), 
('La casa de los espiritus', 2),
('La piedra Folosofal', 3);

insert into user (name, age, address) values
('Juan Perez', 28, 'Calle inventada Numero X'), 
('Luis Godinez', 20, 'Calle delirio Numero Y'),
('Jorge Lopez', 33, 'Calle esquizofrenia Numero C');

insert into review (userId, bookId, comment) values
(1, 1, 'Muy buen libro, profundo'), 
(2, 2, 'Está aburrido, no lo leas'), 
(3, 3, 'Ni bueno ni malo, está equis'); 

insert into loan (userId, bookId, startDate, endDate) values
(1, 1, '2026-03-09', '2026-03-20'),
(2, 2, '2026-03-09', '2026-03-20'),
(3, 3, '2026-03-09', '2026-03-20');

delete from author where id=4;
delete from author where id IN (5, 6);
delete from book where id IN (4, 5, 6);
update user set name = 'Daniel Sanchez' where id=1;

select * from author join book on author.id= book.authorId; 

select a.name as 'Nombre del autor', b.name as 'Nombre del libro' from author a join book b on a.id= b.authorId; 

insert into author (name) values 
('Carlos Ruiz Zafon'), 
('Laini Taylor'); 

update author set id = 4 where id = 7;
update author set id = 5 where id = 8;  

insert into book (name, authorId) values 
('La sombra del viento', 4), 
('Hija de humo y hueso', 5);

delete from review where id IN (4, 5, 6);

ALTER TABLE review AUTO_INCREMENT = 1;