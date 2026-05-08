CREATE DATABASE biblioteca; 

USE biblioteca; 

create table autor (
	autorId int auto_increment primary key, 
    nombre varchar(100) not null
    );
    
create table libro (
	libroId int auto_increment primary key, 
    nombre varchar(150) not null,
    autorId int, 
    foreign key (autorId) references autor(autorId)
); 

create table usuario (
usuarioId int auto_increment primary key, 
nombre varchar(150) not null, 
autorId int, 
direccion varchar(200)
);

create table reseña (
reseñaId int auto_increment primary key, 
usuarioId int, 
libroId int, 
comentario varchar(250),
foreign key (usuarioId) references usuario(usuarioId), 
foreign key (libroId) references libro(libroId)
);

create table prestamo (
prestamoId int auto_increment primary key, 
usuarioId int, 
libroId int, 
fecha_inicio date, 
fecha_final date, 
foreign key (usuarioId) references usuario(usuarioId),
foreign key (libroId) references libro(libroId)
);

Alter table usuario 
change column autorId edad int; 

