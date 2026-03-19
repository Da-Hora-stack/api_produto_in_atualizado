drop function if exists  total_de_voltas;
DELIMITER //
create function total_de_voltas(
	_id_equipe int,
    _id_corrida int
)
returns int
reads sql data -- deterministic | reads sql data | no sql
begin 
	declare total int;
    set total = (
	select count(id)
	from dados_corridas
	where id_corrida = _id_corrida
	and id_equipe = _id_equipe
	);
return total;
end 
// DELIMITER ;

drop function if exists tempo_p_volta;

delimiter //
create function tempo_p_volta(
	_id_equipe int,
    _id_corrida int
)
returns TIME
reads sql data -- deterministic | reads sql data | no sql
begin
	declare velocidade float;
    set velocidade = (
		select avg(tempo_volta)
		from dados_corridas
		where id_corrida = _id_corrida
		and id_equipe   = _id_equipe
    );
	return velocidade;
end

// delimiter ;

select tempo_p_volta(1,1);

delimiter //

create function melhor_volta(
	_id_equipe int,
    _id_corrida int
)
		returns time
		reads sql data
		begin
		declare volta time;
		set volta = (
		select min(tempo_volta)
		from dados_corridas
		where id_corrida = _id_corrida
		and id_equipe = _id_equipe
	);
	return volta;
end 

// delimiter ;

select melhor_volta(1,1);


