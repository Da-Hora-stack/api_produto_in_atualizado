insert into equipes (nome, codigo)
values 
("loud", 1209),
("mclaren", 1210),
("ferrari",  1211),
("furia", 1212),
("pain", 1213),
("mercedes", 1214),
("red bull", 1215),
("mibr", 1216),
("audi", 1217);
insert into participantes (nome)
values 	
("joão gugu"),
("oscar piassi"),
("leclerc"),
("fallen"),
("titan"),
("kimi"),
("verstapen"),
("aspas"),
("jacinto"),
("cleiton"),
("julia"),
("kauanny"),
("Garcia");

insert into equipes_participantes (id_participante, id_equipe)
values 
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,9),
(11,1),
(12,1),
(13,1);
 
 insert into corridas (nome)
 values
 ("gp italia"),
 ("gp alemanha"),
 ("gp pqp");
 
 insert into pistas (nome, distancia)
 values
 ("Circuito de Silverstone", 3 ),
 ("Shanghai International Circuit", 1),
 ("Interlagos", 2 );
 
 insert into dados_corridas (id_corrida, id_equipe, tempo_volta)
 values
("1",'1', "00:01:40");
 

 