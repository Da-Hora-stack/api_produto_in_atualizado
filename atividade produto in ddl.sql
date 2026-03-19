drop database if exists pi_idev4_2026_grupo6;
create database if not exists pi_idev4_2026_grupo6;
use pi_idev4_2026_grupo6;
create table if not exists equipes (
	id int primary key not null auto_increment,
    nome varchar(255) not null,
    codigo longtext not null
);

create table if not exists participantes (
	id int primary key not null auto_increment,
    nome varchar(255) not null
);

create table if not exists equipes_participantes (
	id int primary key not null auto_increment,
    id_participante int not null,
    id_equipe int not null,
    foreign key (id_participante) references participantes(id),
    foreign key (id_equipe) references equipes(id)
    );

create table if not exists pistas (
id int primary key not null auto_increment,
nome varchar(255) not null,
id_equipe int null,
distancia float not null,
foreign key (id_equipe) references equipes(id)
);

create table if not exists corridas(
	id int primary key not null auto_increment,
    nome varchar (255) not null
);

create table if not exists dados_corridas(
	id int primary key not null auto_increment,
	id_corrida int not null,
    id_equipe int not null,
    tempo_volta time null,
    foreign key (id_equipe) references equipes(id),
    foreign key (id_corrida) references corridas(id)
    );

create table if not exists podiums (
	id int primary key not null auto_increment,
    id_corrida int not null,
    id_equipe int not null,
    total_volta int not null,
    melhor_volta int not null,
    tempo_ultima_volta time not null,
	velocidade_media float not null,
    posicao int not null,
    foreign key (id_equipe) references equipes(id),
	foreign key (id_corrida) references corridas(id)
);