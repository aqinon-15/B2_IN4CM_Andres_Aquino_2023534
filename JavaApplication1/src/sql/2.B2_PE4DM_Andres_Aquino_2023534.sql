-- andres aquino - 2023534 - in4cm
-- script_db_dml_andres_aquino_avance1.sql

use cinedb_in4cm;

-- ------------------------------------------------------------
-- insert directos - peliculas (20 registros)
-- ------------------------------------------------------------

insert into peliculas (titulo, anio_estreno, clasificacion) values
('the godfather',          1972, 'r'),
('schindler list',         1993, 'r'),
('pulp fiction',           1994, 'r'),
('the dark knight',        2008, 'pg-13'),
('forrest gump',           1994, 'pg-13'),
('inception',              2010, 'pg-13'),
('interstellar',           2014, 'pg-13'),
('the matrix',             1999, 'r'),
('gladiator',              2000, 'r'),
('titanic',                1997, 'pg-13'),
('avengers endgame',       2019, 'pg-13'),
('jurassic park',          1993, 'pg-13'),
('the lion king',          1994, 'g'),
('home alone',             1990, 'pg'),
('good will hunting',      1997, 'r'),
('shutter island',         2010, 'r'),
('la la land',             2016, 'pg-13'),
('parasite',               2019, 'r'),
('joker',                  2019, 'r'),
('everything everywhere',  2022, 'r');

-- ------------------------------------------------------------
-- insert directos - estudio_cine (20 registros)
-- ------------------------------------------------------------

insert into estudio_cine (nombre_estudio, pais, sede_central) values
('warner bros',          'estados unidos', 'burbank, california'),
('universal pictures',   'estados unidos', 'universal city, california'),
('paramount pictures',   'estados unidos', 'los angeles, california'),
('columbia pictures',    'estados unidos', 'culver city, california'),
('walt disney pictures', 'estados unidos', 'burbank, california'),
('20th century studios', 'estados unidos', 'los angeles, california'),
('dreamworks',           'estados unidos', 'glendale, california'),
('lionsgate',            'estados unidos', 'santa monica, california'),
('mgm',                  'estados unidos', 'beverly hills, california'),
('new line cinema',      'estados unidos', 'los angeles, california'),
('miramax',              'estados unidos', 'los angeles, california'),
('a24',                  'estados unidos', 'nueva york'),
('focus features',       'estados unidos', 'nueva york'),
('studiocanal',          'francia',        'paris'),
('canal plus',           'francia',        'paris'),
('working title films',  'reino unido',    'londres'),
('bbc films',            'reino unido',    'londres'),
('toho',                 'japon',          'tokio'),
('bong joon-ho prod',    'corea del sur',  'seoul'),
('alcon entertainment',  'estados unidos', 'los angeles, california');

-- ------------------------------------------------------------
-- insert directos - actores (20 registros)
-- ------------------------------------------------------------

insert into actores (cui, nombre_actores, nombre_artistico, nacionalidad, nacimiento) values
(10000000001, 'robert john downey jr',    'robert downey jr',   'estadounidense', '1965-04-04'),
(10000000002, 'scarlett johansson',        'scarlett johansson', 'estadounidense', '1984-11-22'),
(10000000003, 'leonardo wilhelm dicaprio', 'leonardo dicaprio',  'estadounidense', '1974-11-11'),
(10000000004, 'meryl streep',              'meryl streep',       'estadounidense', '1949-06-22'),
(10000000005, 'joaquin rafael phoenix',    'joaquin phoenix',    'estadounidense', '1974-10-28'),
(10000000006, 'cate blanchett',            'cate blanchett',     'australiana',    '1969-05-14'),
(10000000007, 'denzel hayes washington',   'denzel washington',  'estadounidense', '1954-12-28'),
(10000000008, 'natalie hershlag',          'natalie portman',    'israelí',        '1981-06-09'),
(10000000009, 'tom hanks',                 'tom hanks',          'estadounidense', '1956-07-09'),
(10000000010, 'brad pitt',                 'brad pitt',          'estadounidense', '1963-12-18'),
(10000000011, 'charlize theron',           'charlize theron',    'sudafricana',    '1975-08-07'),
(10000000012, 'morgan freeman',            'morgan freeman',     'estadounidense', '1937-06-01'),
(10000000013, 'keanu charles reeves',      'keanu reeves',       'canadiense',     '1964-09-02'),
(10000000014, 'matt damon',                'matt damon',         'estadounidense', '1970-10-08'),
(10000000015, 'anne jacqueline hathaway',  'anne hathaway',      'estadounidense', '1982-11-12'),
(10000000016, 'christoph waltz',           'christoph waltz',    'austriaco',      '1956-10-04'),
(10000000017, 'lupita amondi nyongo',      'lupita nyongo',      'keniana',        '1983-03-01'),
(10000000018, 'rami said malek',           'rami malek',         'estadounidense', '1981-05-12'),
(10000000019, 'saoirse una ronan',         'saoirse ronan',      'irlandesa',      '1994-04-12'),
(10000000020, 'michelle yeoh choo kheng',  'michelle yeoh',      'malaya',         '1962-08-06');

-- ------------------------------------------------------------
-- insert directos - papel (20 registros)
-- ------------------------------------------------------------

insert into papel (personaje, nombre_personaje) values
('vito_corleone', 'vito corleone'),
('iron_man',      'tony stark / iron man'),
('joker',         'arthur fleck / joker'),
('forrest',       'forrest gump'),
('neo',           'neo / thomas anderson'),
('maximus',       'maximus decimus meridius'),
('jack_dawson',   'jack dawson'),
('rose',          'rose dewitt bukater'),
('oskar',         'oskar schindler'),
('batman',        'bruce wayne / batman'),
('harley_quinn',  'harley quinn'),
('black_widow',   'natasha romanoff'),
('wonder_woman',  'diana prince'),
('sherlock',      'sherlock holmes'),
('elsa',          'reina elsa'),
('mia_dolan',     'mia dolan'),
('ki_woo',        'ki-woo kim'),
('evelyn',        'evelyn wang'),
('thanos',        'thanos'),
('hannibal',      'hannibal lecter');

-- ------------------------------------------------------------
-- insert directos - usuario (20 registros)
-- ------------------------------------------------------------

insert into usuario (username, contrasena, correo) values
('andres_aq',   'pass1234',  'andres@mail.com'),
('maria_lopez', 'ml2024',    'maria@mail.com'),
('carlos_r',    'cr_pass',   'carlos@mail.com'),
('lucia_f',     'luci99',    'lucia@mail.com'),
('pedro_m',     'pedrom1',   'pedro@mail.com'),
('sofia_v',     'sofv2023',  'sofia@mail.com'),
('jorge_t',     'jt_cine',   'jorge@mail.com'),
('elena_s',     'elenas1',   'elena@mail.com'),
('raul_k',      'rk2024',    'raul@mail.com'),
('ana_b',       'anab99',    'ana@mail.com'),
('luis_g',      'luisg1',    'luis@mail.com'),
('paula_h',     'ph2024',    'paula@mail.com'),
('ivan_d',      'ivand1',    'ivan@mail.com'),
('natalia_r',   'natr2023',  'natalia@mail.com'),
('diego_c',     'dc_cine',   'diego@mail.com'),
('valeria_p',   'vp2024',    'valeria@mail.com'),
('hector_l',    'hl_pass',   'hector@mail.com'),
('camila_o',    'cam2024',   'camila@mail.com'),
('jose_m',      'jm_user',   'jose@mail.com'),
('daniela_q',   'dq2024',    'daniela@mail.com');

-- ------------------------------------------------------------
-- insert directos - lista_favoritos (20 registros)
-- ------------------------------------------------------------

insert into lista_favoritos (username, id_pelicula, cui_actor) values
('andres_aq',   1,  10000000001),
('maria_lopez', 2,  10000000003),
('carlos_r',    3,  10000000010),
('lucia_f',     4,  10000000013),
('pedro_m',     5,  10000000009),
('sofia_v',     6,  10000000003),
('jorge_t',     7,  10000000015),
('elena_s',     8,  10000000002),
('raul_k',      9,  10000000007),
('ana_b',       10, 10000000009),
('luis_g',      11, 10000000001),
('paula_h',     12, 10000000020),
('ivan_d',      13, 10000000009),
('natalia_r',   14, 10000000004),
('diego_c',     15, 10000000014),
('valeria_p',   16, 10000000006),
('hector_l',    17, 10000000002),
('camila_o',    18, 10000000005),
('jose_m',      19, 10000000005),
('daniela_q',   20, 10000000020);

-- ------------------------------------------------------------
-- insert con sp_insertar_pelicula
-- ------------------------------------------------------------

call sp_insertar_pelicula('a beautiful mind',     2001, 'pg-13');
call sp_insertar_pelicula('the truman show',      1998, 'pg');
call sp_insertar_pelicula('braveheart',           1995, 'r');
call sp_insertar_pelicula('the silence of lambs', 1991, 'r');
call sp_insertar_pelicula('cast away',            2000, 'pg-13');

-- insert con sp_insertar_estudio_cine

call sp_insertar_estudio_cine('amblin entertainment',  'estados unidos', 'los angeles, california');
call sp_insertar_estudio_cine('blumhouse productions', 'estados unidos', 'los angeles, california');
call sp_insertar_estudio_cine('plan b entertainment',  'estados unidos', 'beverly hills, california');
call sp_insertar_estudio_cine('legendary pictures',    'estados unidos', 'burbank, california');
call sp_insertar_estudio_cine('gk films',              'estados unidos', 'los angeles, california');

-- insert con sp_insertar_actor

call sp_insertar_actor(10000000021, 'christian charles bale', 'christian bale', 'britanico',      '1974-01-30');
call sp_insertar_actor(10000000022, 'emma charlotte stone',   'emma stone',     'estadounidense', '1988-11-06');
call sp_insertar_actor(10000000023, 'ryan thomas gosling',    'ryan gosling',   'canadiense',     '1980-11-12');
call sp_insertar_actor(10000000024, 'viola davis',            'viola davis',    'estadounidense', '1965-08-11');
call sp_insertar_actor(10000000025, 'anthony hopkins',        'anthony hopkins','britanico',      '1937-12-31');

-- insert con sp_insertar_papel

call sp_insertar_papel('alfred',     'alfred pennyworth');
call sp_insertar_papel('sebastian',  'sebastian wilder');
call sp_insertar_papel('don_vito_2', 'don vito joven');
call sp_insertar_papel('mia_sp',     'mia thermopolis');
call sp_insertar_papel('max_rock',   'max rockatansky');

-- insert con sp_insertar_usuario

call sp_insertar_usuario('fernanda_z', 'fz2024',  'fernanda@mail.com');
call sp_insertar_usuario('roberto_n',  'rn_pass', 'roberto@mail.com');
call sp_insertar_usuario('adriana_m',  'am2024',  'adriana@mail.com');
call sp_insertar_usuario('samuel_b',   'sb_user', 'samuel@mail.com');
call sp_insertar_usuario('teresa_w',   'tw2024',  'teresa@mail.com');

-- insert con sp_insertar_lista_favoritos

call sp_insertar_lista_favoritos('fernanda_z', 21, 10000000022);
call sp_insertar_lista_favoritos('roberto_n',  22, 10000000025);
call sp_insertar_lista_favoritos('adriana_m',  23, 10000000021);
call sp_insertar_lista_favoritos('samuel_b',   24, 10000000023);
call sp_insertar_lista_favoritos('teresa_w',   25, 10000000024);

-- ------------------------------------------------------------
-- update y delete de prueba
-- ------------------------------------------------------------

call sp_actualizar_pelicula(1, 'the godfather restaurada', 1972, 'r');
call sp_actualizar_actor(10000000001, 'robert john downey jr', 'rdj', 'estadounidense', '1965-04-04');
call sp_actualizar_usuario('andres_aq', 'nueva_pass_2024', 'andres_nuevo@mail.com');
call sp_actualizar_lista_favoritos(1, 2, 10000000003);

-- ------------------------------------------------------------
-- lectura con stored procedures
-- ------------------------------------------------------------

call sp_leer_peliculas();
call sp_leer_actores();
call sp_leer_usuarios();
call sp_leer_papeles();
call sp_leer_estudios();
call sp_leer_lista_favoritos();

-- ------------------------------------------------------------
-- invocacion de vistas
-- ------------------------------------------------------------

select * from vista_peliculas;
select * from vista_actores;
select * from vista_lista_favoritos;
select * from vista_estudios_por_pais;
select * from vista_usuarios;