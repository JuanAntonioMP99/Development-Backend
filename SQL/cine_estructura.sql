CREATE DATABASE cine; 

USE cine; 

create table espectador (
espectadorID int auto_increment primary key,
nombre varchar (100) not null
);

create table sala (
salaID int auto_increment primary key,
Num_sala varchar (100) not null
);

create table pelicula (
peliculaID int auto_increment primary key,
titulo varchar (100) not null,
descripcion varchar (1000) not null
);

create table funcion (
funcionID int auto_increment primary key,
dia_hora datetime, 
salaID int,
foreign key (salaID) references sala(salaID),
peliculaID int,
foreign key (peliculaID) references pelicula(peliculaID)
);

create table boleto (
boletoID int auto_increment primary key,
dia_hora datetime,
funcionID int,
foreign key (funcionID) references funcion(funcionID),
espectadorID int,
foreign key (espectadorID) references espectador(espectadorID)
);
Alter table funcion 
change column dia_hora horario time; 
