-- andres aquino - 2023534 - in4cm
-- script_db_ddl_andres_aquino_avance1.sql

drop database if exists cinedb_in4cm;
create database if not exists cinedb_in4cm;
use cinedb_in4cm;

-- ------------------------------------------------------------
-- tablas
-- ------------------------------------------------------------

create table peliculas (
    id_pelicula   int auto_increment primary key,
    titulo        varchar(100) not null,
    anio_estreno  year not null,
    clasificacion varchar(15)
);

create table estudio_cine (
    nombre_estudio varchar(100) primary key,
    pais           varchar(100) not null,
    sede_central   varchar(100)
);

create table actores (
    cui              bigint primary key,
    nombre_actores   varchar(100) not null,
    nombre_artistico varchar(100) not null,
    nacionalidad     varchar(100) not null,
    nacimiento       date
);

create table papel (
    personaje        varchar(100) primary key,
    nombre_personaje varchar(100) not null
);

create table usuario (
    username   varchar(100) primary key,
    contrasena varchar(100) not null,
    correo     varchar(100)
);

create table lista_favoritos (
    id_favorito int auto_increment primary key,
    username    varchar(100) not null,
    id_pelicula int not null,
    cui_actor   bigint not null,
    foreign key (username)    references usuario(username)
        on delete cascade on update cascade,
    foreign key (id_pelicula) references peliculas(id_pelicula)
        on delete restrict on update cascade,
    foreign key (cui_actor)   references actores(cui)
        on delete restrict on update cascade
);

-- ------------------------------------------------------------
-- procedimientos almacenados - peliculas
-- ------------------------------------------------------------

delimiter $$

create procedure sp_insertar_pelicula(
    in p_titulo        varchar(100),
    in p_anio_estreno  year,
    in p_clasificacion varchar(15)
)
begin
    if p_titulo is null or p_titulo = '' then
        signal sqlstate '45000'
            set message_text = 'error: el titulo no puede estar vacio.';
    else
        insert into peliculas (titulo, anio_estreno, clasificacion)
        values (p_titulo, p_anio_estreno, p_clasificacion);
        select 'pelicula insertada correctamente.' as mensaje;
    end if;
end$$

create procedure sp_leer_peliculas()
begin
    select id_pelicula, titulo, anio_estreno,
           ifnull(clasificacion, 'sin clasificar') as clasificacion
    from peliculas
    order by anio_estreno desc;
end$$

create procedure sp_actualizar_pelicula(
    in p_id_pelicula   int,
    in p_titulo        varchar(100),
    in p_anio_estreno  year,
    in p_clasificacion varchar(15)
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe
    from peliculas where id_pelicula = p_id_pelicula;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: la pelicula no existe.';
    else
        update peliculas
        set titulo        = p_titulo,
            anio_estreno  = p_anio_estreno,
            clasificacion = p_clasificacion
        where id_pelicula = p_id_pelicula;
        select 'pelicula actualizada correctamente.' as mensaje;
    end if;
end$$

create procedure sp_eliminar_pelicula(
    in p_id_pelicula int
)
begin
    declare v_existe int default 0;
    declare v_en_uso int default 0;
    select count(*) into v_existe from peliculas       where id_pelicula = p_id_pelicula;
    select count(*) into v_en_uso from lista_favoritos where id_pelicula = p_id_pelicula;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: la pelicula no existe.';
    elseif v_en_uso > 0 then
        signal sqlstate '45000'
            set message_text = 'error: no se puede eliminar, la pelicula esta en lista de favoritos.';
    else
        delete from peliculas where id_pelicula = p_id_pelicula;
        select 'pelicula eliminada correctamente.' as mensaje;
    end if;
end$$

-- ------------------------------------------------------------
-- procedimientos almacenados - actores
-- ------------------------------------------------------------

create procedure sp_insertar_actor(
    in p_cui              bigint,
    in p_nombre_actores   varchar(100),
    in p_nombre_artistico varchar(100),
    in p_nacionalidad     varchar(100),
    in p_nacimiento       date
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from actores where cui = p_cui;
    if v_existe > 0 then
        signal sqlstate '45000'
            set message_text = 'error: ya existe un actor con ese cui.';
    else
        insert into actores (cui, nombre_actores, nombre_artistico, nacionalidad, nacimiento)
        values (p_cui, p_nombre_actores, p_nombre_artistico, p_nacionalidad, p_nacimiento);
        select 'actor insertado correctamente.' as mensaje;
    end if;
end$$

create procedure sp_leer_actores()
begin
    select cui, nombre_actores, nombre_artistico, nacionalidad, nacimiento
    from actores
    order by nombre_artistico;
end$$

create procedure sp_actualizar_actor(
    in p_cui              bigint,
    in p_nombre_actores   varchar(100),
    in p_nombre_artistico varchar(100),
    in p_nacionalidad     varchar(100),
    in p_nacimiento       date
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from actores where cui = p_cui;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el actor no existe.';
    else
        update actores
        set nombre_actores   = p_nombre_actores,
            nombre_artistico = p_nombre_artistico,
            nacionalidad     = p_nacionalidad,
            nacimiento       = p_nacimiento
        where cui = p_cui;
        select 'actor actualizado correctamente.' as mensaje;
    end if;
end$$

create procedure sp_eliminar_actor(
    in p_cui bigint
)
begin
    declare v_existe int default 0;
    declare v_en_uso int default 0;
    select count(*) into v_existe from actores         where cui       = p_cui;
    select count(*) into v_en_uso from lista_favoritos where cui_actor = p_cui;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el actor no existe.';
    elseif v_en_uso > 0 then
        signal sqlstate '45000'
            set message_text = 'error: no se puede eliminar, el actor esta en lista de favoritos.';
    else
        delete from actores where cui = p_cui;
        select 'actor eliminado correctamente.' as mensaje;
    end if;
end$$

-- ------------------------------------------------------------
-- procedimientos almacenados - usuario
-- ------------------------------------------------------------

create procedure sp_insertar_usuario(
    in p_username   varchar(100),
    in p_contrasena varchar(100),
    in p_correo     varchar(100)
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from usuario where username = p_username;
    if v_existe > 0 then
        signal sqlstate '45000'
            set message_text = 'error: el username ya esta en uso.';
    else
        insert into usuario (username, contrasena, correo)
        values (p_username, p_contrasena, p_correo);
        select 'usuario insertado correctamente.' as mensaje;
    end if;
end$$

create procedure sp_leer_usuarios()
begin
    select username, correo from usuario order by username;
end$$

create procedure sp_actualizar_usuario(
    in p_username   varchar(100),
    in p_contrasena varchar(100),
    in p_correo     varchar(100)
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from usuario where username = p_username;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el usuario no existe.';
    else
        update usuario
        set contrasena = p_contrasena,
            correo     = p_correo
        where username = p_username;
        select 'usuario actualizado correctamente.' as mensaje;
    end if;
end$$

create procedure sp_eliminar_usuario(
    in p_username varchar(100)
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from usuario where username = p_username;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el usuario no existe.';
    else
        delete from usuario where username = p_username;
        select 'usuario y sus favoritos eliminados correctamente.' as mensaje;
    end if;
end$$

-- ------------------------------------------------------------
-- procedimientos almacenados - estudio_cine
-- ------------------------------------------------------------

create procedure sp_insertar_estudio_cine(
    in p_nombre_estudio varchar(100),
    in p_pais           varchar(100),
    in p_sede_central   varchar(100)
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from estudio_cine where nombre_estudio = p_nombre_estudio;
    if v_existe > 0 then
        signal sqlstate '45000'
            set message_text = 'error: el estudio ya existe.';
    else
        insert into estudio_cine (nombre_estudio, pais, sede_central)
        values (p_nombre_estudio, p_pais, p_sede_central);
        select 'estudio insertado correctamente.' as mensaje;
    end if;
end$$

create procedure sp_leer_estudios()
begin
    select nombre_estudio, pais, sede_central
    from estudio_cine
    order by pais;
end$$

create procedure sp_actualizar_estudio_cine(
    in p_nombre_estudio varchar(100),
    in p_pais           varchar(100),
    in p_sede_central   varchar(100)
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from estudio_cine where nombre_estudio = p_nombre_estudio;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el estudio no existe.';
    else
        update estudio_cine
        set pais         = p_pais,
            sede_central = p_sede_central
        where nombre_estudio = p_nombre_estudio;
        select 'estudio actualizado correctamente.' as mensaje;
    end if;
end$$

create procedure sp_eliminar_estudio_cine(
    in p_nombre_estudio varchar(100)
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from estudio_cine where nombre_estudio = p_nombre_estudio;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el estudio no existe.';
    else
        delete from estudio_cine where nombre_estudio = p_nombre_estudio;
        select 'estudio eliminado correctamente.' as mensaje;
    end if;
end$$

-- ------------------------------------------------------------
-- procedimientos almacenados - papel
-- ------------------------------------------------------------

create procedure sp_insertar_papel(
    in p_personaje        varchar(100),
    in p_nombre_personaje varchar(100)
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from papel where personaje = p_personaje;
    if v_existe > 0 then
        signal sqlstate '45000'
            set message_text = 'error: el personaje ya existe.';
    else
        insert into papel (personaje, nombre_personaje)
        values (p_personaje, p_nombre_personaje);
        select 'papel insertado correctamente.' as mensaje;
    end if;
end$$

create procedure sp_leer_papeles()
begin
    select personaje, nombre_personaje from papel order by nombre_personaje;
end$$

create procedure sp_actualizar_papel(
    in p_personaje        varchar(100),
    in p_nombre_personaje varchar(100)
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from papel where personaje = p_personaje;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el personaje no existe.';
    else
        update papel
        set nombre_personaje = p_nombre_personaje
        where personaje = p_personaje;
        select 'papel actualizado correctamente.' as mensaje;
    end if;
end$$

create procedure sp_eliminar_papel(
    in p_personaje varchar(100)
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from papel where personaje = p_personaje;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el personaje no existe.';
    else
        delete from papel where personaje = p_personaje;
        select 'papel eliminado correctamente.' as mensaje;
    end if;
end$$

-- ------------------------------------------------------------
-- procedimientos almacenados - lista_favoritos
-- ------------------------------------------------------------

create procedure sp_insertar_lista_favoritos(
    in p_username    varchar(100),
    in p_id_pelicula int,
    in p_cui_actor   bigint
)
begin
    declare v_user  int default 0;
    declare v_peli  int default 0;
    declare v_actor int default 0;
    select count(*) into v_user  from usuario  where username    = p_username;
    select count(*) into v_peli  from peliculas where id_pelicula = p_id_pelicula;
    select count(*) into v_actor from actores   where cui         = p_cui_actor;
    if v_user = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el usuario no existe.';
    elseif v_peli = 0 then
        signal sqlstate '45000'
            set message_text = 'error: la pelicula no existe.';
    elseif v_actor = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el actor no existe.';
    else
        insert into lista_favoritos (username, id_pelicula, cui_actor)
        values (p_username, p_id_pelicula, p_cui_actor);
        select 'favorito agregado correctamente.' as mensaje;
    end if;
end$$

create procedure sp_leer_lista_favoritos()
begin
    select
        lf.id_favorito,
        u.username,
        u.correo,
        p.titulo           as pelicula,
        p.anio_estreno,
        a.nombre_artistico as actor
    from lista_favoritos lf
    join usuario   u on lf.username    = u.username
    join peliculas p on lf.id_pelicula = p.id_pelicula
    join actores   a on lf.cui_actor   = a.cui
    order by u.username;
end$$

create procedure sp_actualizar_lista_favoritos(
    in p_id_favorito int,
    in p_id_pelicula int,
    in p_cui_actor   bigint
)
begin
    declare v_existe int default 0;
    declare v_peli   int default 0;
    declare v_actor  int default 0;
    select count(*) into v_existe from lista_favoritos where id_favorito = p_id_favorito;
    select count(*) into v_peli   from peliculas        where id_pelicula = p_id_pelicula;
    select count(*) into v_actor  from actores           where cui        = p_cui_actor;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el favorito no existe.';
    elseif v_peli = 0 then
        signal sqlstate '45000'
            set message_text = 'error: la pelicula no existe.';
    elseif v_actor = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el actor no existe.';
    else
        update lista_favoritos
        set id_pelicula = p_id_pelicula,
            cui_actor   = p_cui_actor
        where id_favorito = p_id_favorito;
        select 'favorito actualizado correctamente.' as mensaje;
    end if;
end$$

create procedure sp_eliminar_lista_favoritos(
    in p_id_favorito int
)
begin
    declare v_existe int default 0;
    select count(*) into v_existe from lista_favoritos where id_favorito = p_id_favorito;
    if v_existe = 0 then
        signal sqlstate '45000'
            set message_text = 'error: el favorito no existe.';
    else
        delete from lista_favoritos where id_favorito = p_id_favorito;
        select 'favorito eliminado correctamente.' as mensaje;
    end if;
end$$

delimiter ;

-- ------------------------------------------------------------
-- vistas
-- ------------------------------------------------------------

create view vista_peliculas as
select
    id_pelicula,
    titulo,
    anio_estreno,
    ifnull(clasificacion, 'sin clasificar') as clasificacion
from peliculas;

create view vista_actores as
select
    cui,
    nombre_actores,
    nombre_artistico,
    nacionalidad,
    nacimiento
from actores;

create view vista_lista_favoritos as
select
    lf.id_favorito,
    u.username,
    u.correo,
    p.titulo           as pelicula,
    p.anio_estreno,
    a.nombre_artistico as actor
from lista_favoritos lf
join usuario   u on lf.username    = u.username
join peliculas p on lf.id_pelicula = p.id_pelicula
join actores   a on lf.cui_actor   = a.cui;

create view vista_estudios_por_pais as
select
    pais,
    count(*) as total_estudios,
    group_concat(nombre_estudio order by nombre_estudio separator ', ') as estudios
from estudio_cine
group by pais;

create view vista_usuarios as
select username, correo from usuario;